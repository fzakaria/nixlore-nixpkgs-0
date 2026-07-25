From: "albassort" <albassort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libriscv: init at unstable-2026-07-25
Date: Sat, 25 Jul 2026 05:43:29 +0000
Message-ID: <545477.rc3649568137@nixpkgs.nixlore.dev>
In-Reply-To: <545477.rc3649508746@nixpkgs.nixlore.dev>
References: <545477@nixpkgs.nixlore.dev> <545477.rc3649508746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545477#discussion_r3649568137
X-GitHub-Login: albassort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libriscv/package.nix b/pkgs/by-name/li/libriscv/package.nix
> @@ -0,0 +1,52 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  cmake,
> +}:
> +let
> +  tinycc = fetchFromGitHub {

There is no option to use a pre-installed TCC in the code. Also, just using the source of the normal package won't work see: https://github.com/TinyCC/tinycc/commit/5cf2a86904fd7923a83d6dc8559ebabf2c7e4f0a.

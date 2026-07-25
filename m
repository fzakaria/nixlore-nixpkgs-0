From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libriscv: init at unstable-2026-07-25
Date: Sat, 25 Jul 2026 07:16:07 +0000
Message-ID: <545477.rc3649740478@nixpkgs.nixlore.dev>
In-Reply-To: <545477.rc3649508746@nixpkgs.nixlore.dev>
References: <545477@nixpkgs.nixlore.dev> <545477.rc3649508746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545477#discussion_r3649740478
X-GitHub-Login: toastal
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

BUT… for anyone looking here (in case I forget to follow up). I approve the rest, I’m just feeling there’s room to improve how this could be handled (even if I don’t know what would be best).

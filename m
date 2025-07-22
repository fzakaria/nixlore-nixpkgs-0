From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpff: 20111114 -> 20231205
Date: Tue, 22 Jul 2025 08:47:42 +0000
Message-ID: <427383.rc2221757482@nixpkgs.nixlore.dev>
In-Reply-To: <427383.patch.cd6364be9e47@nixpkgs.nixlore.dev>
References: <427383@nixpkgs.nixlore.dev> <427383.patch.cd6364be9e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427383#discussion_r2221757482
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpff/package.nix b/pkgs/by-name/li/libpff/package.nix
> @@ -8,11 +8,11 @@
>  
>  stdenv.mkDerivation rec {

Do you think switching to `finalAttrs` pattern could be done in this PR, in a new commit ?

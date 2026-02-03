From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add pname and version
Date: Tue, 03 Feb 2026 15:23:44 +0000
Message-ID: <486470.rc2759633373@nixpkgs.nixlore.dev>
In-Reply-To: <486470.rc2759248646@nixpkgs.nixlore.dev>
References: <486470@nixpkgs.nixlore.dev> <486470.rc2759248646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486470#discussion_r2759633373
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -4,6 +4,8 @@ let
>  
>      argsStdenv@{
>        name ? "stdenv",
> +      pname ? name,
> +      version ? lib.trivial.version,

Yeah I think `lib.trivial.version` is currently the best we have for internal derivations like stdenv and hooks.

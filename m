From: "lzszt" <lzszt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-editor-gui: Pin nodejs to nodejs22
Date: Tue, 20 Jan 2026 14:11:09 +0000
Message-ID: <477694.rc2708526067@nixpkgs.nixlore.dev>
In-Reply-To: <477694.rc2677628980@nixpkgs.nixlore.dev>
References: <477694@nixpkgs.nixlore.dev> <477694.rc2677628980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477694#discussion_r2708526067
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
> @@ -28,7 +29,7 @@ let
>        '';
>  in
>  
> -buildNpmPackage {
> +buildNpmPackage.override { nodejs = nodejs_22; } {

I've changed the PR to only set nodejs.

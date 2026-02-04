From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: migrate to by-name
Date: Wed, 04 Feb 2026 15:19:13 +0000
Message-ID: <486941.rc2764547766@nixpkgs.nixlore.dev>
In-Reply-To: <486941.patch.1711fcc6770e@nixpkgs.nixlore.dev>
References: <486941@nixpkgs.nixlore.dev> <486941.patch.1711fcc6770e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486941#discussion_r2764547766
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-extensions-cli/package.nix b/pkgs/by-name/gn/gnome-extensions-cli/package.nix
> @@ -26,7 +19,7 @@ buildPythonApplication rec {
>  
>    nativeBuildInputs = [
>      gobject-introspection
> -    poetry-core
> +    python3Packages.poetry-core

Consider moving poetry-core to `build-system`.

From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.linphone-desktop-bin: init at 6.1.2
Date: Fri, 06 Feb 2026 12:02:44 +0000
Message-ID: <487595.rc2773797418@nixpkgs.nixlore.dev>
In-Reply-To: <487595.rc2773670561@nixpkgs.nixlore.dev>
References: <487595@nixpkgs.nixlore.dev> <487595.rc2773670561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487595#discussion_r2773797418
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linphone-bin/package.nix b/pkgs/by-name/li/linphone-bin/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  appimageTools,
> +  fetchurl,
> +}:
> +
> +appimageTools.wrapType2 rec {

I had it with `let ... in` first, but then when I tried nix-update with the update script it messed up the version variable.
Now I tried it once again and it worked fine, strange.

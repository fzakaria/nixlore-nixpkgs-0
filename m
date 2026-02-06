From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.linphone-desktop-bin: init at 6.1.2
Date: Fri, 06 Feb 2026 12:03:03 +0000
Message-ID: <487595.rc2773798489@nixpkgs.nixlore.dev>
In-Reply-To: <487595.rc2773654612@nixpkgs.nixlore.dev>
References: <487595@nixpkgs.nixlore.dev> <487595.rc2773654612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487595#discussion_r2773798489
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linphone-bin/package.nix b/pkgs/by-name/li/linphone-bin/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +      install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/scalable/apps/linphone.svg \
> +        $out/share/icons/hicolor/scalable/apps/linphone.svg
> +    '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {

thanks for the info :)

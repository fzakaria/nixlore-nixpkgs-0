From: "hensoko" <hensoko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: init at 0.0.42
Date: Thu, 24 Jul 2025 16:30:29 +0000
Message-ID: <426985.rc2228998487@nixpkgs.nixlore.dev>
In-Reply-To: <426985.rc2228619798@nixpkgs.nixlore.dev>
References: <426985@nixpkgs.nixlore.dev> <426985.rc2228619798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426985#discussion_r2228998487
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solidtime-desktop/package.nix b/pkgs/by-name/so/solidtime-desktop/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      --add-flags $out/opt/solidtime-desktop
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "solidtime-desktop";
> +      exec = "solidtime-desktop %U";
> +      icon = "solidtime-desktop";

I copy it now to share/icons/hicolor/1024x1024/solidtime-desktop.png

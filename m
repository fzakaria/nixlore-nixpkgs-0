From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xperifirm: init at 5.8.1
Date: Sat, 21 Mar 2026 19:32:36 +0000
Message-ID: <499538.rc2970049766@nixpkgs.nixlore.dev>
In-Reply-To: <499538.patch.5d4ba9cc6d49@nixpkgs.nixlore.dev>
References: <499538@nixpkgs.nixlore.dev> <499538.patch.5d4ba9cc6d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499538#discussion_r2970049766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xperifirm/package.nix b/pkgs/by-name/xp/xperifirm/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      --suffix GTK_PATH : "${gnome-themes-extra}/lib/gtk-2.0" \
> +      --set GTK2_RC_FILES "$out/etc/gtk-2.0/gtkrc"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Allows you to download the current firmware for all Sony Xperia-line smartphones, tablets and accessories released since 2013 (excluding Xperia R1/R1 Plus).";

```suggestion
    description = "Allows you to download the current firmware for all Sony Xperia-line smartphones, tablets and accessories released since 2013 (excluding Xperia R1/R1 Plus)";
```

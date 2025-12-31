From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starfox64recomp: init at 1.0.3
Date: Wed, 31 Dec 2025 20:36:44 +0000
Message-ID: <474000.rc2655868377@nixpkgs.nixlore.dev>
In-Reply-To: <474000.patch.08380305f1e4@nixpkgs.nixlore.dev>
References: <474000@nixpkgs.nixlore.dev> <474000.patch.08380305f1e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474000#discussion_r2655868377
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starfox64recomp/package.nix b/pkgs/by-name/st/starfox64recomp/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "Starfox64Recompiled";
> +      icon = "Starfox64Recompiled";
> +      exec = "Starfox64Recompiled";
> +      comment = "Recompilation of Starfox 64";
> +      genericName = "Recompilation of Starfox 64";

This is not a generic name, that would be something like "rail shooter game". I'd just drop it since it's optional.
```suggestion
```

From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Sun, 21 Sep 2025 01:58:21 +0000
Message-ID: <444217.rc2365897495@nixpkgs.nixlore.dev>
In-Reply-To: <444217.rc2363352143@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.rc2363352143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2365897495
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +      --inherit-argv0
> +
> +    mkdir -p $out/share/icons/hicolor/1024x1024/apps
> +    install -Dm644 build/icon.png $out/share/icons/hicolor/1024x1024/apps/graphest.png
> +  '';
> +
> +  desktopItems = [
> +    (makeDesktopItem {

This does not seem to work. I reverted to `desktopItems` list.

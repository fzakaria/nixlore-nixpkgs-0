From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magicq: init at 1.9.7.3
Date: Thu, 15 Jan 2026 19:36:03 +0000
Message-ID: <479203.rc2695698836@nixpkgs.nixlore.dev>
In-Reply-To: <479203.patch.7c15ec860670@nixpkgs.nixlore.dev>
References: <479203@nixpkgs.nixlore.dev> <479203.patch.7c15ec860670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479203#discussion_r2695698836
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magicq/package.nix b/pkgs/by-name/ma/magicq/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    cat <<EOF > $out/share/applications/magicq.desktop
> +    [Desktop Entry]
> +    Type=Application
> +    Name=MagicQ
> +    Exec=$out/bin/magicq
> +    Path=$out/opt/magicq/
> +    Icon=magicq
> +    Categories=AudioVideo;Lighting;Qt;'';

It's probably better to use `makeDesktopItem` instead.

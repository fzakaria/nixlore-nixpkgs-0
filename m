From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandex-music: 5.63.1 -> 5.116.3
Date: Wed, 26 Aug 2026 11:59:20 +0000
Message-ID: <556576.rc3862478241@nixpkgs.nixlore.dev>
In-Reply-To: <556576.rc3860334808@nixpkgs.nixlore.dev>
References: <556576@nixpkgs.nixlore.dev> <556576.rc3860334808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556576#discussion_r3862478241
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
> @@ -1,122 +1,78 @@
> [...]
>      description = "Personal recommendations, selections for any occasion and new music";
>      homepage = "https://music.yandex.ru/";
> -    downloadPage = "https://music.yandex.ru/download/";
> -    changelog = "https://github.com/cucumber-sp/yandex-music-linux/releases/tag/v${version}";
> +    downloadPage = "https://desktop.app.music.yandex.net/stable/";
>      license = lib.licenses.unfree;
> -    platforms = lib.platforms.linux;
> +    platforms = [ "x86_64-linux" ];

You can check it on qemu-arm machine. I can do this after vacation a couple of weeks later

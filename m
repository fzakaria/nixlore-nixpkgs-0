From: "maxmosk" <maxmosk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandexmusic: init at 5.67.0
Date: Thu, 11 Sep 2025 09:39:39 +0000
Message-ID: <441840.rc2339792173@nixpkgs.nixlore.dev>
In-Reply-To: <441840.rc2339621534@nixpkgs.nixlore.dev>
References: <441840@nixpkgs.nixlore.dev> <441840.rc2339621534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441840#discussion_r2339792173
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandexmusic/package.nix b/pkgs/by-name/ya/yandexmusic/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "yandexmusic";
> +  version = "5.67.0";
> +  src = fetchurl {
> +    url = "https://music-desktop-application.s3.yandex.net/stable/Yandex_Music_amd64_${version}.deb";
> +    hash = "sha256-UyFqM8rNj7Z87VtqN3L3fQY/0UlAgJev3iQ2bGlybVw=";
> +  };
> +

Seems like problem doesn't exists
@qweered can you resolve this thread?

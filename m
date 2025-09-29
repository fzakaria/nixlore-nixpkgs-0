From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-systemd: 0.1.1 -> 1.1.0
Date: Mon, 29 Sep 2025 07:05:20 +0000
Message-ID: <447091.rc2386910967@nixpkgs.nixlore.dev>
In-Reply-To: <447091.patch.922ba8beb9c6@nixpkgs.nixlore.dev>
References: <447091@nixpkgs.nixlore.dev> <447091.patch.922ba8beb9c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447091#discussion_r2386910967
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-systemd/package.nix b/pkgs/by-name/ro/rofi-systemd/package.nix
> @@ -13,13 +13,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "IvanMalison";
>      repo = "rofi-systemd";
> -    rev = "v${version}";
> -    sha256 = "0lgffb6rk1kf91j4j303lzpx8w2g9zy2gk99p8g8pk62a30c5asm";
> +    tag = "v${version}";
> +    sha256 = "1zwbw119mblp5b6dj4h92fi0y2ymimlgh4bawi5ks2051hpq6c1a";

while you change rev to tag, might as well change sha256 to hash and regenerate it

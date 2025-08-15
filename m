From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arashi: init at 25.08.3
Date: Fri, 15 Aug 2025 01:35:32 +0000
Message-ID: <433774.rc2278055451@nixpkgs.nixlore.dev>
In-Reply-To: <433774.rc2277674008@nixpkgs.nixlore.dev>
References: <433774@nixpkgs.nixlore.dev> <433774.rc2277674008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433774#discussion_r2278055451
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arashi/package.nix b/pkgs/by-name/ar/arashi/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Arashi icon theme";
> +    homepage = "https://github.com/0hStormy/Arashi";
> +    license = lib.licenses.cc-by-sa-40;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ ];

Please read: [How to become a maintainer](https://github.com/NixOS/nixpkgs/tree/master/maintainers#how-to-become-a-maintainer)

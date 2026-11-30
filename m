From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpgframework: init at 5.6.1; commlink6: init at 1.14.0
Date: Mon, 30 Nov 2026 15:14:50 +0000
Message-ID: <589177.rc4741172473@nixpkgs.nixlore.dev>
In-Reply-To: <589177.rc4720937545@nixpkgs.nixlore.dev>
References: <589177@nixpkgs.nixlore.dev> <589177.rc4720937545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589177#discussion_r4741172473
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpgframework/package.nix b/pkgs/by-name/rp/rpgframework/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    homepage = "https://www.rpgframework.de";
> +    downloadPage = "https://bitbucket.org/rpgframework-cloud/rpgframework/src/master/";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ guelakais ];
> +    platforms = with lib.platforms; [
> +      linux
> +      windows
> +    ];

Understood. I was actually a bit confused when I started working with this language framework and didn't see a `meta.platforms` entry in the examples. I will remove it immediately.

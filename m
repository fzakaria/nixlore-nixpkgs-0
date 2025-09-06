From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlclient: 4.18.0-3768 -> 4.19.0-4005
Date: Sat, 06 Sep 2025 17:40:56 +0000
Message-ID: <440575.rc2328023476@nixpkgs.nixlore.dev>
In-Reply-To: <440575.patch.1a4943a67fab@nixpkgs.nixlore.dev>
References: <440575@nixpkgs.nixlore.dev> <440575.patch.1a4943a67fab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440575#discussion_r2328023476
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlclient/package.nix b/pkgs/by-name/tl/tlclient/package.nix
> @@ -9,71 +9,64 @@
> [...]
> +      url = "https://www.cendio.com/thinlinc/docs/legal/eula";
> +      free = false;
>      };
> -  }
> -)
> +    homepage = "https://www.cendio.com/";
> +    changelog = "https://www.cendio.com/thinlinc/docs/relnotes/${version}/";
> +    maintainers = with lib.maintainers; [ felixalbrigtsen ];

I no longer use or have access to a server running thinlinc, would you be interested in adding yourself as a maintainer here?

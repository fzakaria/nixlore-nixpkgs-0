From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonflydb: 0.1.0 -> 1.34.2
Date: Fri, 17 Oct 2025 21:09:37 +0000
Message-ID: <452792.rc2441258297@nixpkgs.nixlore.dev>
In-Reply-To: <452792.patch.c3f511b9e678@nixpkgs.nixlore.dev>
References: <452792@nixpkgs.nixlore.dev> <452792.patch.c3f511b9e678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452792#discussion_r2441258297
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragonflydb/package.nix b/pkgs/by-name/dr/dragonflydb/package.nix
> @@ -1,109 +1,275 @@
> [...]
> +  };
> +
> +  lua-dragonfly = fetchFromGitHub {
> +    owner = "dragonflydb";
> +    repo = "lua";
> +    tag = "Dragonfly-5.4.6a";
> +    hash = "sha256-uLNe+hLihu4wMW/wstGnYdPa2bGPC5UiNE+VyNIYY2c=";
> +  };

Same here.

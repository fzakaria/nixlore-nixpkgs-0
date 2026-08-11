From: "KangaZero" <KangaZero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shdoc: init at 1.4
Date: Tue, 11 Aug 2026 07:19:09 +0000
Message-ID: <542050.rc3755971866@nixpkgs.nixlore.dev>
In-Reply-To: <542050.rc3753017666@nixpkgs.nixlore.dev>
References: <542050@nixpkgs.nixlore.dev> <542050.rc3753017666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542050#discussion_r3755971866
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shdoc/package.nix b/pkgs/by-name/sh/shdoc/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "reconquest";
> +    repo = "shdoc";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-jJSSN9rVKsYkqCABFdtW3W3hDNfivhR+Y6axjbexwds=";
> +  };
> +

All changes applied! Thanks

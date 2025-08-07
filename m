From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Thu, 07 Aug 2025 09:13:45 +0000
Message-ID: <431688.rc2259659914@nixpkgs.nixlore.dev>
In-Reply-To: <431688.r3096166250@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.r3096166250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2259659914
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -529,6 +529,37 @@ Package upgrades with more extensive changes require more verbose commit message
> [...]
> +
> +```
> +pkg-name: add zlib support
> +```
> +
> +This is important for automatic builds by CI, which is building all packages
> +appearing in the commits' prefixes, _if_ they are also being directly built by
> +Hydra. This means that e.g `python3Packages` should be used instead of

Where does the "if they are also built by hydra" come from? Is that really true?

I can't find it in https://github.com/nixos/ofborg?tab=readme-ov-file#automatic-building, which I *assume* you meant by "this is in a different repository".

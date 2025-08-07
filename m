From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Thu, 07 Aug 2025 09:38:05 +0000
Message-ID: <431688.rc2259720363@nixpkgs.nixlore.dev>
In-Reply-To: <431688.rc2259659914@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.rc2259659914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2259720363
X-GitHub-Login: doronbehar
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

> _assume_ you meant by "this is in a different repository".

Correct.

> Where does the "if they are also built by hydra" come from? Is that really true?

These are my words which may not be accurate. I was considering using the word `recursed into` as that's also how we name the Nix functions that define this behavior, but that doesn't sound very explanatory so I used "directly built" which maybe should have been "_directly_ build". Feel free to give another idea.

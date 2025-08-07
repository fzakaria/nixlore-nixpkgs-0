From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Thu, 07 Aug 2025 09:35:17 +0000
Message-ID: <431688.rc2259713743@nixpkgs.nixlore.dev>
In-Reply-To: <431688.rc2259657063@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.rc2259657063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2259713743
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -529,6 +529,37 @@ Package upgrades with more extensive changes require more verbose commit message
> [...]
> +When changing a package `pkg-name`, use it as a prefix for the commit title as
> +in the following example:
> +
> +```
> +pkg-name: add zlib support
> +```
> +
> +This is important for automatic builds by CI, which is building all packages

> Should we be more specific than "CI" and say "ofborg"?

I too was thinking about this, and I tend to use the inclusive term, because we might do replace ofborg for this too? You maybe have more context:

https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2968067049

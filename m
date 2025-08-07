From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Thu, 07 Aug 2025 10:29:55 +0000
Message-ID: <431688.rc2259861998@nixpkgs.nixlore.dev>
In-Reply-To: <431688.rc2259657063@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.rc2259657063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2259861998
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

> I see. There is no plan right now to replace ofborg for _building_. These commit prefixes are only for building, so it should be fine to mention ofborg explicitly.

I still slightly prefer to use 'CI', as it is not another name / term introduced, and the later is very specific to our ecosystem.

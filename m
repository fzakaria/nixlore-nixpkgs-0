From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/problems: add problems.licenseless
Date: Sat, 21 Nov 2026 12:28:45 +0000
Message-ID: <588311.rc4652465840@nixpkgs.nixlore.dev>
In-Reply-To: <588311.patch.38d33f5ee470@nixpkgs.nixlore.dev>
References: <588311@nixpkgs.nixlore.dev> <588311.patch.38d33f5ee470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588311#discussion_r4652465840
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -215,6 +215,7 @@ Currently, the following problem kinds are known (with more reserved to be added
>  
>  - "removal": The package is planned to be removed some time in the future. Unique.
>  - "deprecated": The package relies on software which has reached its end of life.
> +- "licenseless": Automatically generated for packages with `meta.license == []`. Unique, not manually specifiable.
>  - "maintainerless": Automatically generated for packages with `meta.maintainers == []`. Unique, not manually specifiable.
>  - "broken": Automatically generated for packages with `meta.broken = true`.

What does "unique" mean here? This is not a problem with this PR, but we should clarify this at some point.

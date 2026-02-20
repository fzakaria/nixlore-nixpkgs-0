From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Fri, 20 Feb 2026 14:18:01 +0000
Message-ID: <478539.rc2833417358@nixpkgs.nixlore.dev>
In-Reply-To: <478539.rc2776515778@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev> <478539.rc2776515778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#discussion_r2833417358
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -166,6 +168,57 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +A package may have several problems associated with it.
> +These can be either manually declared in `meta.problems`, or automatically generated from its other `meta` attributes.
> +Each problem has a name, a "kind", a message, and optionally a list of URLs.
> +Not all kinds can be manually specified in `meta.problems`, and some kinds can exist only up to once per package.
> +Currently, the following problem kinds are known (with more reserved to be added in the future):
> +
> +- "removal": The package is planned to be removed some time in the future. Unique.
> +- "deprecated": The package relies on software which has reached its end of life.

As already replied in https://github.com/NixOS/nixpkgs/pull/478539#discussion_r2678174185, I'd rather not try to specify how this should be used exactly. For now I just want to make sure the mechanism works as the RFC specifies.

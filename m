From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: discourage style reviews not based on written rules
Date: Thu, 25 Sep 2025 06:10:55 +0000
Message-ID: <445898.rc2377858898@nixpkgs.nixlore.dev>
In-Reply-To: <445898.patch.1543459f99c6@nixpkgs.nixlore.dev>
References: <445898@nixpkgs.nixlore.dev> <445898.patch.1543459f99c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445898#discussion_r2377858898
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -661,6 +661,11 @@ If you have any problems with formatting, please ping the [formatting team](http
>    As an exception, an explicit conditional expression with null can be used when fixing a important bug without triggering a mass rebuild.
>    If this is done a follow up pull request _should_ be created to change the code to `lib.optional(s)`.
>  
> +- Any style choices not covered here should be left at the discretion of the authors of changes and _not_ commented in reviews.
> +  This is to avoid churn as contributors with different styles undo each other's changes,
> +  ensure that style rules are written down and consistent (and can thus be followed when authoring changes, reducing review cycles),
> +  and to encourage reviews to focus on more impactful considerations.

The "one sentence per line" style *is* documented at: https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line

So - let's use that :)

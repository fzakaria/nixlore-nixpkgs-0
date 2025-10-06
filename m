From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: establish builtins prefix convention for prelude
Date: Mon, 06 Oct 2025 12:41:00 +0000
Message-ID: <449123.rc2406048439@nixpkgs.nixlore.dev>
In-Reply-To: <449123.patch.abc82de435ee@nixpkgs.nixlore.dev>
References: <449123@nixpkgs.nixlore.dev> <449123.patch.abc82de435ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449123#discussion_r2406048439
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -683,6 +661,15 @@ If you have any problems with formatting, please ping the [formatting team](http
>    As an exception, an explicit conditional expression with null can be used when fixing a important bug without triggering a mass rebuild.
>    If this is done a follow up pull request _should_ be created to change the code to `lib.optional(s)`.
>  
> +- Certain [prelude
> +  attributes](https://nix.dev/manual/nix/latest/language/builtins.html) should

The https://github.com/NixOS/nix/pull/14015 change is not yet visible on this link. Is this the correct one?

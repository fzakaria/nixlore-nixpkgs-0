From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.holistic-trace-analysis: drop
Date: Sat, 28 Feb 2026 16:31:14 +0000
Message-ID: <495250.rc2867623390@nixpkgs.nixlore.dev>
In-Reply-To: <495250.rc2867618625@nixpkgs.nixlore.dev>
References: <495250@nixpkgs.nixlore.dev> <495250.rc2867618625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495250#discussion_r2867623390
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -235,6 +235,7 @@ mapAliases {
>    heif-image-plugin = throw "heif-image-plugin has been removed due to lack of upstream maintenance and breakage. Use `pillow-heif` instead."; # added 2025-09-17
>    hglib = throw "'hglib' has been renamed to/replaced by 'python-hglib'"; # Converted to throw 2025-10-29
>    hijri-converter = hijridate; # added 2025-08-07
> +  holistic-trace-analysis = throw "'holistic-trace-analysis' was removed because there is no such package on PyPI"; # added 2026-02-28

Yes, this package should have a different name. But I'm not gonna fix someone else's obvious mistake.

From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhttp: rename from rHttp, enable strictDeps and structuredAttrs
Date: Sun, 05 Jul 2026 11:21:33 +0000
Message-ID: <489661.rc3524778376@nixpkgs.nixlore.dev>
In-Reply-To: <489661.patch.cccaf100f95a@nixpkgs.nixlore.dev>
References: <489661@nixpkgs.nixlore.dev> <489661.patch.cccaf100f95a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489661#discussion_r3524778376
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1966,6 +1966,7 @@ mapAliases {
>    retroarchFull = throw "'retroarchFull' has been renamed to/replaced by 'retroarch-full'"; # Converted to throw 2025-10-27
>    retroshare06 = throw "'retroshare06' has been renamed to/replaced by 'retroshare'"; # Converted to throw 2025-10-27
>    rewind-ai = throw "'rewind-ai' has been removed due to lack of of maintenance upstream"; # Added 2025-08-03
> +  rHttp = rhttp; # Added 2026-07-05

I think that the `warnAlias` form should be preferred. Otherwise LGTM

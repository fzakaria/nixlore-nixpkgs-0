From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.retinaface: rename to retina-face, cleanup
Date: Thu, 13 Aug 2026 11:21:53 +0000
Message-ID: <552227.rc3774875341@nixpkgs.nixlore.dev>
In-Reply-To: <552227.rc3774214167@nixpkgs.nixlore.dev>
References: <552227@nixpkgs.nixlore.dev> <552227.rc3774214167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552227#discussion_r3774875341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -628,6 +628,7 @@ mapAliases {
>    requests_oauthlib = throw "'requests_oauthlib' has been renamed to/replaced by 'requests-oauthlib'"; # Converted to throw 2025-10-29
>    requests_toolbelt = throw "'requests_toolbelt' has been renamed to/replaced by 'requests-toolbelt'"; # Converted to throw 2025-10-29
>    restructuredtext_lint = throw "'restructuredtext_lint' has been renamed to/replaced by 'restructuredtext-lint'"; # Converted to throw 2025-10-29
> +  retinaface = warnAlias "'retinaface' was incorrectly named and refers to the 'retina-face' package." retina-face; # Added 2026-08-13

I have no strong feelings about this.

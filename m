From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spsdk: drop
Date: Fri, 05 Jun 2026 21:39:29 +0000
Message-ID: <527947.rc3365525661@nixpkgs.nixlore.dev>
In-Reply-To: <527947.patch.70912ace8f10@nixpkgs.nixlore.dev>
References: <527947@nixpkgs.nixlore.dev> <527947.patch.70912ace8f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527947#discussion_r3365525661
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -583,6 +583,7 @@ mapAliases {
>    sphinxcontrib_httpdomain = throw "'sphinxcontrib_httpdomain' has been renamed to/replaced by 'sphinxcontrib-httpdomain'"; # Converted to throw 2025-10-29
>    sphinxcontrib_newsfeed = throw "'sphinxcontrib_newsfeed' has been renamed to/replaced by 'sphinxcontrib-newsfeed'"; # Converted to throw 2025-10-29
>    sphinxcontrib_plantuml = throw "'sphinxcontrib_plantuml' has been renamed to/replaced by 'sphinxcontrib-plantuml'"; # Converted to throw 2025-10-29
> +  spsdk = throw "'spsdk' has been removed as it was broken and unmaintained"; # Added 2026-06-04

Usually, when we mention "unmaintained" here, we refer to the state of the upstream project, not the nixpkgs derivation.

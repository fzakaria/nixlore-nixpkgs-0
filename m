From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cromfs: drop
Date: Fri, 05 Jun 2026 14:29:03 +0000
Message-ID: <528432.rc3363314732@nixpkgs.nixlore.dev>
In-Reply-To: <528432.rc3363249006@nixpkgs.nixlore.dev>
References: <528432@nixpkgs.nixlore.dev> <528432.rc3363249006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528432#discussion_r3363314732
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -568,6 +568,7 @@ mapAliases {
>    crispyDoom = throw "'crispyDoom' has been renamed to/replaced by 'crispy-doom'"; # Converted to throw 2025-10-27
>    critcl = throw "'critcl' has been renamed to/replaced by 'tclPackages.critcl'"; # Converted to throw 2025-10-27
>    criticality-score = throw "'criticality-score' has been removed, as it is unmaintained upstream"; # Added 2026-02-18
> +  cromfs = throw "'cromfs' has been removed due to lack of fuse 3 support"; # Added 2026-06-05

Added the second link.

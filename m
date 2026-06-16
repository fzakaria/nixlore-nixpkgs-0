From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Tue, 16 Jun 2026 18:30:42 +0000
Message-ID: <532071.rc3423104574@nixpkgs.nixlore.dev>
In-Reply-To: <532071.rc3420080770@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.rc3420080770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3423104574
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -36,14 +36,10 @@
> [...]
> -  for new clusters starting in v1.36 (existing clusters will keep their current ingress upon upgrade to avoid breakage). This transition brings the following structural changes:
> -  - Airgapped Environments: The rke2-images-core tarball now contains Traefik images instead of ingress-nginx. The standalone rke2-images-traefik tarball has been removed.
> -    Users who must continue using ingress-nginx will now need to manually provide the rke2-images-ingress-nginx tarball.
> -  - Future Removal: The ingress-nginx chart will not receive any additional updates and will be completely removed in v1.37 for community users.
> -
>  - `requireFile` now sets `meta.license = lib.licenses.unfree` by default. Users of `requireFile`-based derivations that preserve this default will need to explicitly allow their evaluation as described in [](#sec-allow-unfree).
>  
> +- `homebox` v0.26.0 introduced a new, required value to be set, `auth-api-key-pepper`. It cannot be started without this.

Sounds good I'll reference the item in the options and the env var name. Should I link to the docs? IDK how often their URL/structure changes so I'm nervous that it might shift underneath us.

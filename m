From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphhopper: make the dependencies more stable to avoid constant hash changes
Date: Sun, 01 Nov 2026 20:32:29 +0000
Message-ID: <581051.rc4437227040@nixpkgs.nixlore.dev>
In-Reply-To: <581051.rc4431571355@nixpkgs.nixlore.dev>
References: <581051@nixpkgs.nixlore.dev> <581051.rc4431571355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581051#discussion_r4437227040
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphhopper/version.toml b/pkgs/by-name/gr/graphhopper/version.toml
> @@ -5,4 +5,4 @@ mapsBundle = "0.0.0-f171bcf55e447bf494348dd274cd377b73c951f6"
>  [hash]
>  src = "sha256-On4ovNr5MRRafpkhrpcKxRUgs5AwdtD5BD7AmC+iTj0="
>  mapsBundle = "sha256-ehwWBIuYBwXu7W7uHYYuGl0lS4s6Tm5c4BfKPkY+w0A="
> -mvnDeps = "sha256-dCqPqB6UTrJQyYJk/NvamD6sGK7sNeJ3FkGWxSKcBAk="
> +mvnDeps = "sha256-tTJZ88vYPp1U35FClpKXB0WcwXF6N2/Wm5xRlZu0EiQ="

Today I've got:
```
error: hash mismatch in fixed-output derivation '/nix/store/wxj05p45ahg2d831q6m9nrx38bn82z1m-graphhopper-dependencies.drv':
         specified: sha256-dCqPqB6UTrJQyYJk/NvamD6sGK7sNeJ3FkGWxSKcBAk=
            got:    sha256-Rb8R6CY8Qc/Wy0WpZHwCaXslay0/guX92VzMQwMYOCs=
```
Looks like depends on time.

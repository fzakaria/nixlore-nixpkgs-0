From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 9.4 -> 10.1
Date: Tue, 13 Oct 2026 15:29:48 +0000
Message-ID: <526756.rc4260644074@nixpkgs.nixlore.dev>
In-Reply-To: <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
References: <526756@nixpkgs.nixlore.dev> <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526756#discussion_r4260644074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-kyodialog/update.sh b/pkgs/by-name/cu/cups-kyodialog/update.sh
> @@ -0,0 +1,177 @@
> [...]
> +# documented API. Any Kyocera printer's product page has a server-
> +# rendered downloads.name-<base64>.html variant though, which embeds
> +# the whole download catalog as JSON in a `dc-models-json` attribute --
> +# including the current version of the generic Linux driver bundle this
> +# derivation fetches. ECOSYS P2040dw below is just a stable, verified
> +# anchor page; unrelated to which printer this overlay is actually used
> +# with.
> +

```suggestion

```

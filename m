From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 9.4 -> 10.1
Date: Tue, 13 Oct 2026 15:31:32 +0000
Message-ID: <526756.rc4260664225@nixpkgs.nixlore.dev>
In-Reply-To: <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
References: <526756@nixpkgs.nixlore.dev> <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526756#discussion_r4260664225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-kyodialog/update.sh b/pkgs/by-name/cu/cups-kyodialog/update.sh
> @@ -0,0 +1,177 @@
> [...]
> +fi
> +
> +echo "$attr: created new Wayback url for src: $new_url"
> +
> +# postFetch deletes files, so the fixed-output hash covers the
> +# *processed* tree, not the raw download -- nix-prefetch-url can't help
> +# here. nurl builds the derivation with a deliberately wrong hash and
> +# reads the real one off the resulting mismatch.

```suggestion
```

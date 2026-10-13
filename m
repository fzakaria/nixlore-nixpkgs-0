From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 9.4 -> 10.1
Date: Tue, 13 Oct 2026 15:30:03 +0000
Message-ID: <526756.rc4260647114@nixpkgs.nixlore.dev>
In-Reply-To: <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
References: <526756@nixpkgs.nixlore.dev> <526756.patch.0bdf3b4dc5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526756#discussion_r4260647114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-kyodialog/update.sh b/pkgs/by-name/cu/cups-kyodialog/update.sh
> @@ -0,0 +1,177 @@
> [...]
> +
> +attr="${UPDATE_NIX_ATTR_PATH:-cups-kyodialog}"
> +anchor_path="/us/en/printers/ECOSYSP2040DW"
> +downloads_url="https://www.kyoceradocumentsolutions.us/en/support/downloads.name-$(printf '%s' "$anchor_path" | base64 | tr -d '\n').html"
> +
> +# Mirrors what nix-update itself does (see nix_update/eval.nix upstream).
> +# getFlake + engine flags so the eval is reproducible on the nixpkgs
> +# runner's machine, whose nix.conf may not enable flakes by default.

```suggestion
```

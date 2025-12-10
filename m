From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 10 Dec 2025 13:48:14 +0000
Message-ID: <453904.rc2606733117@nixpkgs.nixlore.dev>
In-Reply-To: <453904.patch.d19ba00c0ce1@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.patch.d19ba00c0ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2606733117
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/readme.md b/pkgs/build-support/deno/fetch-deno-deps/readme.md
> @@ -0,0 +1,879 @@
> [...]
> +
> +### Vendor directory
> +
> +Both the JSR and HTTPS packages end up in the vendor directory, if the
> +`--vendor` flag is used or the `"vendor": true` option is set in `deno.json`.
> +
> +**Implementation Notes**: This build helper uses the vendor directory, since it
> +provides a much better interface compared to not using it.

Could be moved to nixos docs.

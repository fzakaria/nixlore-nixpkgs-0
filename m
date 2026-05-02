From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] brlcad: 7.38.2 -> 7.42.2
Date: Sat, 02 May 2026 13:28:40 +0000
Message-ID: <515775.rc3176681876@nixpkgs.nixlore.dev>
In-Reply-To: <515775.patch.6201d2863f63@nixpkgs.nixlore.dev>
References: <515775@nixpkgs.nixlore.dev> <515775.patch.6201d2863f63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515775#discussion_r3176681876
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brlcad/package.nix b/pkgs/by-name/br/brlcad/package.nix
> @@ -3,67 +3,218 @@
> [...]
> -    # This commit was bringing an impurity in the rpath resulting in:
> -    # RPATH of binary /nix/store/rq2hjvfgq2nvh5zxch51ij34rqqdpark-brlcad-7.38.0/bin/tclsh contains a forbidden reference to /build/
> +    # make libgcv work with modern lemon
>      (fetchpatch {
> -      url = "https://github.com/BRL-CAD/brlcad/commit/fbdbf042b2db4c7d46839a17bbf4985cdb81f0ae.patch";
> -      revert = true;
> -      hash = "sha256-Wfihd7TLkE8aOpLdDtYmhhd7nZijiVGh1nbUjWr/BjQ=";
> +      url = "https://github.com/BRL-CAD/brlcad/commit/0dbd82a10040edc45754242ab36ed130a0259fb8.patch";

we need `full_index` for github .patch urls: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches

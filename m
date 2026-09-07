From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhuffle: init at 0.4.0
Date: Mon, 07 Sep 2026 12:24:14 +0000
Message-ID: <560825.rc3949687035@nixpkgs.nixlore.dev>
In-Reply-To: <560825.patch.f66bdc8516ff@nixpkgs.nixlore.dev>
References: <560825@nixpkgs.nixlore.dev> <560825.patch.f66bdc8516ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560825#discussion_r3949687035
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhuffle/package.nix b/pkgs/by-name/rh/rhuffle/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/ctylim/rhuffle/commit/2d750a5a6b372bd4c1f138e4879f200ac1a9cc09.patch";
> +      hash = "sha256-6AVfjtomT47+0DEGdiCb7wVpeRN37slRqzJ2geQx/hI=";
> +    })
> +  ];

Are you sure this is the patch you intended to pull? It seems like it's doing a bunch of work on the github pipeline, which I imagine is irrelevant to building the package.

If you're trying to pull the one open PR, maybe it would be better to vendor it until it's been merged and leave a comment as to why the patch is useful?

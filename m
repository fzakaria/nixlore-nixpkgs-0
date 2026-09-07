From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhuffle: init at 0.4.0
Date: Mon, 07 Sep 2026 12:52:01 +0000
Message-ID: <560825.rc3949894564@nixpkgs.nixlore.dev>
In-Reply-To: <560825.rc3949687035@nixpkgs.nixlore.dev>
References: <560825@nixpkgs.nixlore.dev> <560825.rc3949687035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560825#discussion_r3949894564
X-GitHub-Login: drupol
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

Thanks for the heads up, I changed my approach and fixed it in a different way as applying patches was not really working correctly (issue with Rust builder).

From: "3w36zj6" <3w36zj6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiroa: init at 0.3.0
Date: Tue, 18 Aug 2026 02:14:29 +0000
Message-ID: <553373.rc3800407459@nixpkgs.nixlore.dev>
In-Reply-To: <553373.rc3798226448@nixpkgs.nixlore.dev>
References: <553373@nixpkgs.nixlore.dev> <553373.rc3798226448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553373#discussion_r3800407459
X-GitHub-Login: 3w36zj6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shiroa/package.nix b/pkgs/by-name/sh/shiroa/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      cc0
> +      cc-by-40
> +      gfl
> +      mit
> +      mpl20
> +      ofl
> +      ufl
> +    ];

The extra entries come from [`assets/artifacts/NOTICE`](https://github.com/Myriad-Dreamin/typst/blob/35d94050627eb6f515ec04c8e6eee666f8724563/NOTICE), which is fetched as a [submodule](https://github.com/Myriad-Dreamin/shiroa/tree/v0.3.0/assets) and bundled with the package. The project page only lists the main shiroa and mdBook theme licenses. The list can either be kept conservative, or condensed to the top-level documented licenses if that is preferred.

Which approach do you think would be better here?

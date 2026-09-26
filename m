From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Gifcurry: 3.0.0.1 -> 6.0.1.0, unbroken
Date: Sat, 26 Sep 2026 17:57:02 +0000
Message-ID: <488237.rc4112230813@nixpkgs.nixlore.dev>
In-Reply-To: <488237.rc2780629671@nixpkgs.nixlore.dev>
References: <488237@nixpkgs.nixlore.dev> <488237.rc2780629671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488237#discussion_r4112230813
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/gifcurry/default.nix b/pkgs/development/haskell-modules/gifcurry/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    ];
> +  };
> +
> +  gstPluginsGood = gst_all_1.gst-plugins-good.override {
> +    gtkSupport = true;
> +  };
> +
> +  base = haskellPackages.callCabal2nix "gifcurry" src { };

> No need to use `overrideCabal`

I meant `callCabal2nix`.  Sorry, it's a typo.

From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] culmus-fancy: init at 0.0.20240129.1
Date: Fri, 14 Aug 2026 18:37:04 +0000
Message-ID: <552619.rc3786304931@nixpkgs.nixlore.dev>
In-Reply-To: <552619.patch.eb2178d26027@nixpkgs.nixlore.dev>
References: <552619@nixpkgs.nixlore.dev> <552619.patch.eb2178d26027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552619#discussion_r3786304931
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260814183704.Y6piPY4jdqzj11Jnmr8w958CF_W3-_tp1_-_El9kt90@z>

> diff --git a/pkgs/by-name/cu/culmus-fancy/package.nix b/pkgs/by-name/cu/culmus-fancy/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    tag = "debian/${version}";
> +    hash = "sha256-ZefHhr1rwCVdLbmvQI305w2k2kDxJURD0KUG8mmEwoc=";
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  installPhase = ''

```suggestion
  nativeBuildInputs = [ installFonts ];
```
I believe the newish [`installFonts`](https://nixos.org/manual/nixpkgs/unstable/#installfonts) hook is the best way to this.

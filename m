From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Fri, 11 Dec 2026 08:49:20 +0000
Message-ID: <600199.rc4885354848@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.23c0e13cb168@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.23c0e13cb168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4885354848
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211084920.3eCFf8aF_M61cmfziz-i_5eakhVk56mWlfBlZFJrzc4@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +    OMP_NUM_THREADS = 1;
> +    NUMEXPR_MAX_THREADS = 1;
> +  };
> +
> +  buildInputs = [
> +    openmpi
> +    fftw'
> +  ];

```suggestion
```

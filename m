From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Fri, 11 Dec 2026 09:02:32 +0000
Message-ID: <600199.rc4885501494@nixpkgs.nixlore.dev>
In-Reply-To: <600199.rc4885354848@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.rc4885354848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4885501494
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

I had seen that. However, I also noticed that you had recently pushed some changes, so I assumed the file was up to date. I must admit I’m a bit confused, as I can only evaluate what is in front of me. In the future, please make sure to push the cleaned-up commit first, and only then resolve any issues. I am genuinely trying to help you with my review.

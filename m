From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Mon, 24 Aug 2026 01:04:44 +0000
Message-ID: <502031.rc3840105419@nixpkgs.nixlore.dev>
In-Reply-To: <502031.rc2970667801@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.rc2970667801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r3840105419
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -8,45 +8,72 @@
> [...]
> +    cachetools
>      kubernetes
>      numpy
> -    poetry-core
> +    pandas
>      prometheus-api-client
> -    prometrix
> +    (prometrix.override { pydantic = pydantic_1; })

I think I did address this, but then reverted it later. Sorry about that! I'm now using `python313Packages.overrideScope` for Pydantic v1.

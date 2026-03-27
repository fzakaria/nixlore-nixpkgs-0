From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.10.0 -> 2.11.0
Date: Fri, 27 Mar 2026 21:59:53 +0000
Message-ID: <502810.rc3003423986@nixpkgs.nixlore.dev>
In-Reply-To: <502810.rc3003397037@nixpkgs.nixlore.dev>
References: <502810@nixpkgs.nixlore.dev> <502810.rc3003397037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502810#discussion_r3003423986
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
> @@ -95,6 +96,13 @@ buildPythonPackage (finalAttrs: {
>      ENABLE_CUDA = cudaSupport;
>    };
>  
> +  preConfigure = lib.optionalString rocmSupport ''

I used the same approach as for another package. You're right though, I moved it to `env`.

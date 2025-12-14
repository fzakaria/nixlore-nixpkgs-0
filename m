From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-binary: fix build with structuredAttrs
Date: Sun, 14 Dec 2025 19:09:15 +0000
Message-ID: <470435.rc2617410618@nixpkgs.nixlore.dev>
In-Reply-To: <470435.rc2616372897@nixpkgs.nixlore.dev>
References: <470435@nixpkgs.nixlore.dev> <470435.rc2616372897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470435#discussion_r2617410618
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.0.2-binary.nix b/pkgs/development/compilers/ghc/9.0.2-binary.nix
> @@ -509,6 +509,8 @@ stdenv.mkDerivation {
>      hadrian = null;
>    };
>  
> +  __structuredAttrs = true;

Does not make sense to me given that we aren't using the feature.

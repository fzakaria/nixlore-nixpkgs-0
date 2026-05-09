From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 18:50:31 +0000
Message-ID: <513858.rc3213724646@nixpkgs.nixlore.dev>
In-Reply-To: <513858.patch.152d862bb082@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.patch.152d862bb082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3213724646
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -528,20 +528,19 @@ let
> [...]
> +                    depsBuildTarget == [ ]
> +                    && depsBuildTargetPropagated == [ ]
> +                    && depsHostHost == [ ]
> +                    && depsHostHostPropagated == [ ]
> +                    && buildInputs == [ ]
> +                    && propagatedBuildInputs == [ ]
> +                    && depsTargetTarget == [ ]
> +                    && depsTargetTargetPropagated == [ ]

Oh, I should have kept reading. :)

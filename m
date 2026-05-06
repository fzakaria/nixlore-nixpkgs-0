From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Wed, 06 May 2026 21:09:00 +0000
Message-ID: <514876.rc3197509866@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3197405871@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3197405871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3197509866
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathicgb/package.nix b/pkgs/by-name/ma/mathicgb/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  preConfigure = "./autogen.sh";
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "Program for computing Groebner basis and signature Grobner bases.";

re: maintainers, how does that work?  What makes someone a maintainer (besides just being in the list)?  Can I just volunteer to maintain these, or does it need to be an already established maintainer?  [Here](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#tools-for-maintainers), it sounds like they want a separate PR for modifying the list.  Can I put that in this PR with myself as the maintainer for the packages?

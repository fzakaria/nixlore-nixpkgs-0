From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prmers: init at 4.15.35-alpha
Date: Wed, 26 Nov 2025 01:07:39 +0000
Message-ID: <464328.rc2562285546@nixpkgs.nixlore.dev>
In-Reply-To: <464328.patch.41f8e4e78d3d@nixpkgs.nixlore.dev>
References: <464328@nixpkgs.nixlore.dev> <464328.patch.41f8e4e78d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464328#discussion_r2562285546
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prmers/package.nix b/pkgs/by-name/pr/prmers/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      PrMers is a high-performance GPU application for Lucas–Lehmer (LL), PRP, and P-1 testing of Mersenne numbers.
> +         It uses OpenCL and integer NTT/IBDWT kernels and is built for long, reliable runs with checkpointing and PrimeNet submission.
> +    '';
> +    homepage = "https://github.com/cherubrock-seb/PrMers";
> +    downloadPage = "https://github.com/cherubrock-seb/PrMers/releases/tag/${finalAttrs.version}";
> +    maintainers = with lib.maintainers; [ dstremur ];
> +    license = lib.licenses.mit;
> +    platforms = [

More like any linux or darwin, at least the makefile does suggest darwin support?

From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lsof: modernize
Date: Sun, 29 Nov 2026 12:56:26 +0000
Message-ID: <547587.rc4731467379@nixpkgs.nixlore.dev>
In-Reply-To: <547587.patch.73d85b298e42@nixpkgs.nixlore.dev>
References: <547587@nixpkgs.nixlore.dev> <547587.patch.73d85b298e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547587#discussion_r4731467379
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsof/package.nix b/pkgs/by-name/ls/lsof/package.nix
> @@ -9,28 +9,40 @@
> [...]
> +    tag = finalAttrs.version;
>      hash = "sha256-o95osjMQvpOVx2b0lCXVp61x2GHQV+HW1iaamVhevng=";
>    };
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +  enableParallelBuilding = true;
> +  doCheck = false; # Does not play well with the Nix sandbox

how?

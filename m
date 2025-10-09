From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openzl: init at 0.1.0
Date: Thu, 09 Oct 2025 05:31:14 +0000
Message-ID: <450160.rc2415611113@nixpkgs.nixlore.dev>
In-Reply-To: <450160.patch.256234f33a2b@nixpkgs.nixlore.dev>
References: <450160@nixpkgs.nixlore.dev> <450160.patch.256234f33a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450160#discussion_r2415611113
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openzl/package.nix b/pkgs/by-name/op/openzl/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    owner = "facebook";
> +    repo = "openzl";
> +    rev = "v${finalAttrs.version}";
> +    fetchSubmodules = true;
> +    hash = "sha256-oL0ajfedlLu0cfXbzpzG8D3cJ3zaB+AfX5BvpHDhv2Q=";
> +  };
> +
> +  postInstall =

It would be nicer if this were below `cmakeFlags`.

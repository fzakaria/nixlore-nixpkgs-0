From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openzl: init at 0.1.0
Date: Tue, 14 Oct 2025 04:46:16 +0000
Message-ID: <450160.rc2427898495@nixpkgs.nixlore.dev>
In-Reply-To: <450160.patch.256234f33a2b@nixpkgs.nixlore.dev>
References: <450160@nixpkgs.nixlore.dev> <450160.patch.256234f33a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450160#discussion_r2427898495
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openzl/package.nix b/pkgs/by-name/op/openzl/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "bin"
> +    "out"
> +    "dev"
> +  ];
> +
> +  postInstall = ''
> +    install -D cli/zli* $bin/bin/zli
> +    install -D tools/sddl/sddl_compiler* $bin/bin/sddl_compiler

`installBin` is probably more appropriate here

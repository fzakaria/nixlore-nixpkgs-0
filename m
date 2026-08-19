From: "cloudglides" <cloudglides@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lookout: init at 0.3.11
Date: Wed, 19 Aug 2026 16:03:50 +0000
Message-ID: <553214.rc3814650326@nixpkgs.nixlore.dev>
In-Reply-To: <553214.rc3813940682@nixpkgs.nixlore.dev>
References: <553214@nixpkgs.nixlore.dev> <553214.rc3813940682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553214#discussion_r3814650326
X-GitHub-Login: cloudglides
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lookout/package.nix b/pkgs/by-name/lo/lookout/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +    "--bins"
> +    "--tests"
> +  ];
> +
> +  npmDeps = fetchNpmDeps {
> +    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
> +    inherit (finalAttrs) src;
> +    fetcherVersion = 2;

heya, fetchNpmDeps only supports fetcher 1 or 2

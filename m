From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.2
Date: Sat, 31 Oct 2026 15:39:53 +0000
Message-ID: <580697.rc4432272170@nixpkgs.nixlore.dev>
In-Reply-To: <580697.patch.97b17a69a490@nixpkgs.nixlore.dev>
References: <580697@nixpkgs.nixlore.dev> <580697.patch.97b17a69a490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580697#discussion_r4432272170
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
> @@ -7,37 +7,57 @@
> [...]
> +    ];
> +
> +  dotnet-runtime =
> +    with dotnetCorePackages;
> +    combinePackages [
> +      runtime_10_0
> +      runtime_11_0
> +    ];

Why do you need both versions at build and runtime?

Also see: https://github.com/NixOS/nixpkgs/pull/566467#discussion_r4278435502

For enabling tests

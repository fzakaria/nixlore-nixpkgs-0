From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.2
Date: Sat, 07 Nov 2026 14:47:06 +0000
Message-ID: <580697.rc4502241624@nixpkgs.nixlore.dev>
In-Reply-To: <580697.rc4432272170@nixpkgs.nixlore.dev>
References: <580697@nixpkgs.nixlore.dev> <580697.rc4432272170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580697#discussion_r4502241624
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

This resolves my concern. Very dumb that it requires both.

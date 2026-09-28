From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sockseek: init at 3.0.5
Date: Mon, 28 Sep 2026 19:32:22 +0000
Message-ID: <567985.rc4126249263@nixpkgs.nixlore.dev>
In-Reply-To: <567985.patch.8d8f6400a4cf@nixpkgs.nixlore.dev>
References: <567985@nixpkgs.nixlore.dev> <567985.patch.8d8f6400a4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567985#discussion_r4126249263
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sockseek/package.nix b/pkgs/by-name/so/sockseek/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    openssl
> +    gccNGPackages.libstdcxx
> +    zlib
> +  ];
> +
> +  selfContainedBuild = true;
> +  dotnet-sdk = dotnetCorePackages.sdk_10_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_10_0;

Just FYI this is technically redundant because `dotnet-runtime` will default to `dotnet-sdk.runtime`, which is the same thing.

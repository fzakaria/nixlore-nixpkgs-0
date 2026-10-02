From: "brudel" <brudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailspin: 6.1.0 -> 7.0.0
Date: Fri, 02 Oct 2026 20:40:06 +0000
Message-ID: <564448.rc4169646061@nixpkgs.nixlore.dev>
In-Reply-To: <564448.rc4137309165@nixpkgs.nixlore.dev>
References: <564448@nixpkgs.nixlore.dev> <564448.rc4137309165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564448#discussion_r4169646061
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailspin/package.nix b/pkgs/by-name/ta/tailspin/package.nix
> @@ -2,28 +2,25 @@
> [...]
> -  cargoHash = "sha256-C3OORW5aeDrRDTlfvRNW3RLE0p8wFs1qbIKl/XpzThs=";
> +  cargoHash = "sha256-kcd6rBoonoCKuybVIVtZqt+njHFhVDTjTyF2UURuOSI=";
>  
> -  postPatch = ''
> -    substituteInPlace tests/utils.rs --replace-fail \
> -      'target/debug' "target/${stdenv.hostPlatform.rust.rustcTargetSpec}/$cargoCheckType"
> -  '';
> +  nativeCheckInputs = [ procps ];

Thanks @abus-sh !!
I just added the suggestion

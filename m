From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] djv: 2.0.8-unstable-2021-07-31 -> 3.1.1
Date: Thu, 30 Oct 2025 07:59:49 +0000
Message-ID: <455551.rc2476752828@nixpkgs.nixlore.dev>
In-Reply-To: <455551.patch.99103b09851f@nixpkgs.nixlore.dev>
References: <455551@nixpkgs.nixlore.dev> <455551.patch.99103b09851f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455551#discussion_r2476752828
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dj/djv/package.nix b/pkgs/by-name/dj/djv/package.nix
> @@ -1,187 +1,94 @@
> [...]
> -      "-DDJV_THIRD_PARTY_JPEG:BOOL=False"
> -      "-DDJV_THIRD_PARTY_TIFF:BOOL=False"
> -    ];
> -
> -    dontInstall = true;
> -    doCheck = true;
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-/SakJ23mi/dz8eUt2UtcgfLtFZiCHy1ME+jWdNS8+Fw=";

```suggestion
    hash = "sha256-/SakJ23mi/dz8eUt2UtcgfLtFZiCHy1ME+jWdNS8+Fw=";
```

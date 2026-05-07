From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneMath: init at 0.9
Date: Thu, 07 May 2026 22:34:22 +0000
Message-ID: <514640.rc3205075335@nixpkgs.nixlore.dev>
In-Reply-To: <514640.patch.a27bda6f6212@nixpkgs.nixlore.dev>
References: <514640@nixpkgs.nixlore.dev> <514640.patch.a27bda6f6212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514640#discussion_r3205075335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneMath/package.nix b/pkgs/by-name/on/oneMath/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +  ];
> +
> +  passthru = lib.optionalAttrs rocmSupport { inherit rocmGpuTarget; };
> +
> +  meta = {
> +    changelog = "https://github.com/uxlfoundation/oneMath/releases/tag/v${finalAttrs.version}";
> +    description = "Unified Math Library for accelerated computing using SYCL";
> +    longDescription = "oneMath is an open-source implementation of the [oneMath specification](https://oneapi-spec.uxlfoundation.org/specifications/oneapi/latest/elements/onemath/source/) that can work with multiple devices using multiple libraries (backends) underneath.";

```suggestion
    longDescription = ''
      oneMath is an open-source implementation of the [oneMath specification](https://oneapi-spec.uxlfoundation.org/specifications/oneapi/latest/elements/onemath/source/) that can work with multiple devices using multiple libraries (backends) underneath.
    '';
```

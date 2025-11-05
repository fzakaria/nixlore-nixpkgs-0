From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] millisecond: init at 0.2.0
Date: Wed, 05 Nov 2025 15:49:59 +0000
Message-ID: <458519.rc2495145042@nixpkgs.nixlore.dev>
In-Reply-To: <458519.patch.ab2f82d14e6a@nixpkgs.nixlore.dev>
References: <458519@nixpkgs.nixlore.dev> <458519.patch.ab2f82d14e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458519#discussion_r2495145042
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millisecond/package.nix b/pkgs/by-name/mi/millisecond/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-SMGcSlbOfBX5gAwB7CaHRthf9EN5QWAN9ZzrcbQXtm8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    wrapGAppsHook4
> +  ];

You can also add `strictDeps = true`, if the previous is fixed

```suggestion
  strictDeps = true;

  nativeBuildInputs = [
    meson
    wrapGAppsHook4
  ];
```

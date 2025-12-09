From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ygege: init at 0.7.1
Date: Tue, 09 Dec 2025 01:10:48 +0000
Message-ID: <469008.rc2600695816@nixpkgs.nixlore.dev>
In-Reply-To: <469008.patch.5c7e0290af85@nixpkgs.nixlore.dev>
References: <469008@nixpkgs.nixlore.dev> <469008.patch.5c7e0290af85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469008#discussion_r2600695816
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yg/ygege/package.nix b/pkgs/by-name/yg/ygege/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    git
> +    rustPlatform.bindgenHook
> +  ];
> +
> +  doCheck = false;

```suggestion
  doCheck = false;
  
  passthru.updateScript = nix-update-script { };
```
Nice to have, https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates

From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calceph: init at 4.0.5
Date: Mon, 01 Sep 2025 02:18:15 +0000
Message-ID: <438803.rc2312765200@nixpkgs.nixlore.dev>
In-Reply-To: <438803.patch.aaf94dac7257@nixpkgs.nixlore.dev>
References: <438803@nixpkgs.nixlore.dev> <438803.patch.aaf94dac7257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438803#discussion_r2312765200
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calceph/package.nix b/pkgs/by-name/ca/calceph/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
> +  ];
> +
> +  meta = {
> +    homepage = "https://www.imcce.fr/inpop/calceph/";

add changelog

```suggestion
    homepage = "https://www.imcce.fr/inpop/calceph/";
    changelog = "https://gitlab.obspm.fr/imcce_calceph/calceph/-/blob/${src.rev}/NEWS";
```

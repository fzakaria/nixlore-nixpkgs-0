From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infrahub: init at 1.11.0
Date: Mon, 21 Sep 2026 20:22:56 +0000
Message-ID: <558140.rc4066094409@nixpkgs.nixlore.dev>
In-Reply-To: <558140.patch.976c49ec6c9c@nixpkgs.nixlore.dev>
References: <558140@nixpkgs.nixlore.dev> <558140.patch.976c49ec6c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558140#discussion_r4066094409
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infrahub/package.nix b/pkgs/by-name/in/infrahub/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +    ariadne-codegen
> +    infrahub-sdk
> +  ];
> +  nativeBuildInputs = [
> +    makeWrapper
> +    python3Packages.pythonRelaxDepsHook
> +  ];
> +  pythonRelaxDeps = true;

If possible specifying the exact packages is preferred. 
```suggestion
  pythonRelaxDeps = [
    "pkg1"
    "pkg3"
  ];
```

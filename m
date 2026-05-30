From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tranquil-pds: init at 0.6.3, tranquil-pds-frontend: init at 0.6.3, nixos/tranquil-pds: init module; nixosTests.tranquil-pds: init
Date: Sat, 30 May 2026 07:30:21 +0000
Message-ID: <525658.rc3328384303@nixpkgs.nixlore.dev>
In-Reply-To: <525658.patch.6e51e9a041e6@nixpkgs.nixlore.dev>
References: <525658@nixpkgs.nixlore.dev> <525658.patch.6e51e9a041e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525658#discussion_r3328384303
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tranquil-pds-frontend/package.nix b/pkgs/by-name/tr/tranquil-pds-frontend/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    url = "https://tangled.org/tranquil.farm/tranquil-pds";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-TORNOFPlbCt4QWNd+bmxkShTUvT/5ynOj+UBYITAhg8=";
> +  };
> +  sourceRoot = "${finalAttrs.src.name}/frontend";
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;

```suggestion
    inherit (finalAttrs) pname version src sourceRoot;
```

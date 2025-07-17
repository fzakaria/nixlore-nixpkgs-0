From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: init at 1.2.12
Date: Thu, 17 Jul 2025 09:34:05 +0000
Message-ID: <425819.rc2212845214@nixpkgs.nixlore.dev>
In-Reply-To: <425819.patch.d63cfc8af389@nixpkgs.nixlore.dev>
References: <425819@nixpkgs.nixlore.dev> <425819.patch.d63cfc8af389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425819#discussion_r2212845214
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +  pname = "rapidraw";
> +  version = "1.2.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "CyberTimon";
> +    repo = "RapidRAW";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-fNTDNGnVgmZ+Ys05IcH6vX3RcBzASgawWBvtZicAPMU=";

im getting a hash missmatch here.

```
error: hash mismatch in fixed-output derivation '/nix/store/gfgdnlhd2qbkd477i965xzsx59dwf5ki-source.drv':
           likely URL: https://github.com/CyberTimon/RapidRAW/archive/refs/tags/v1.2.7.tar.gz
            specified: sha256-fNTDNGnVgmZ+Ys05IcH6vX3RcBzASgawWBvtZicAPMU=
                  got: sha256-tRu9UqsXaBTecDJVjPQZMbQClwIXkEB8HCuLDT6QhXE=
        expected path: /nix/store/pmgdy9las328lq2m0pp3k2n80phxl8in-source
             got path: /nix/store/2v075ik34q6bkxpa3gmf850yl4g0y0fa-source
```

i assume it was after this change https://github.com/NixOS/nixpkgs/pull/425819#discussion_r2210895028

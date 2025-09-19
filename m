From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vacuum-go 0.17.12 -> 0.18.3
Date: Fri, 19 Sep 2025 08:47:55 +0000
Message-ID: <443752.rc2362210590@nixpkgs.nixlore.dev>
In-Reply-To: <443752.patch.525962dd5a8c@nixpkgs.nixlore.dev>
References: <443752@nixpkgs.nixlore.dev> <443752.patch.525962dd5a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443752#discussion_r2362210590
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vacuum-go/package.nix b/pkgs/by-name/va/vacuum-go/package.nix
> @@ -7,14 +7,14 @@
> [...]
>      repo = "vacuum";
>      # using refs/tags because simple version gives: 'the given path has multiple possibilities' error
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-1129ovv85oh2eFgGm2U2pQ8mglWzjyueScshwNlXe8s=";
> +    hash = "sha256-kz5QCxItcrDMnAbwwI/8xhnn74DWzkkJkFX1QRMGwSc=";
>    };
>  
>    vendorHash = "sha256-sdm3RKtHB9uWZy9N+bEz0gRKBU0EuYvX9J15Wj7GmAU=";

Looks like you forgot to update this hash (`vendorHash`)
```
error: hash mismatch in fixed-output derivation '/nix/store/5v2c1hr2vsdkrasxp8krhxqrphky6b0v-vacuum-go-0.18.3-go-modules.drv':
         specified: sha256-sdm3RKtHB9uWZy9N+bEz0gRKBU0EuYvX9J15Wj7GmAU=
            got:    sha256-2GN8YTMO2Vrr0uJMBUNqdj79elJot2OH8xTAc2TfLeE=
```

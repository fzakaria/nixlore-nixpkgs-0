From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-manager: fix build issue
Date: Fri, 28 Aug 2026 15:51:13 +0000
Message-ID: <557155.rc3881994409@nixpkgs.nixlore.dev>
In-Reply-To: <557155.patch.0658f7b584ac@nixpkgs.nixlore.dev>
References: <557155@nixpkgs.nixlore.dev> <557155.patch.0658f7b584ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557155#discussion_r3881994409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/font-manager/package.nix b/pkgs/by-name/fo/font-manager/package.nix
> @@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/FontManager/font-manager/commit/cc0c148d90741e39615e3380d283f684a052dd94.patch";
>        hash = "sha256-bRn+jVjBu6ZqmQCErgcqxv6OyFa4hkPYB5bvK7rEibA=";
>      })
> +    # TODO: drop this patch when merged upstream, see FontManager/font-manager#468

```suggestion
    # TODO: drop this patch when merged upstream and released, see https://github.com/FontManager/font-manager/pull/468
```

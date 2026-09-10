From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Thu, 10 Sep 2026 16:43:07 +0000
Message-ID: <553381.rc3981411645@nixpkgs.nixlore.dev>
In-Reply-To: <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3981411645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/frontend.nix b/pkgs/by-name/ki/kirocrew/frontend.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +
> +buildNpmPackage (finalAttrs: {
> +  pname = "kirocrew-frontend";
> +  inherit (kirocrew) version src;
> +
> +  # The dashboard SPA lives in the website/ subtree of the same source tree
> +  # the Python package is built from.

```suggestion
```

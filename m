From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Thu, 10 Sep 2026 16:42:59 +0000
Message-ID: <553381.rc3981410642@nixpkgs.nixlore.dev>
In-Reply-To: <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3981410642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/frontend.nix b/pkgs/by-name/ki/kirocrew/frontend.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # the Python package is built from.
> +  sourceRoot = "${finalAttrs.src.name}/website";
> +
> +  nodejs = nodejs_22;
> +
> +  # website/package.json declares "engines": { "node": ">=22" }.
> +  # The "build" script (tsc -b && vite build) emits dist/, which
> +  # buildNpmPackage runs by default (npmBuildScript = "build").

```suggestion
```

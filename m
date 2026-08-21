From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyMediaManager: init at 5.3.2
Date: Fri, 21 Aug 2026 19:39:03 +0000
Message-ID: <543024.rc3833148372@nixpkgs.nixlore.dev>
In-Reply-To: <543024.patch.13c15eb6bf90@nixpkgs.nixlore.dev>
References: <543024@nixpkgs.nixlore.dev> <543024.patch.13c15eb6bf90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543024#discussion_r3833148372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinymediamanager/package.nix b/pkgs/by-name/ti/tinymediamanager/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +    TARBALL="dist/tinyMediaManager-${version}-GIT-linux-${sysSrc.arch}.tar.gz"
> +    if [ ! -f "$TARBALL" ]; then
> +      echo "Error: Could not find $TARBALL"
> +      echo "Actual contents of dist/ directory:"
> +      ls -R dist/ || echo "dist/ directory not found"
> +      exit 5
> +    fi
> +

```suggestion
```

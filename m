From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipu7: init
Date: Mon, 10 Aug 2026 22:00:40 +0000
Message-ID: <542085.rc3753723030@nixpkgs.nixlore.dev>
In-Reply-To: <542085.patch.fcee1c6ba31b@nixpkgs.nixlore.dev>
References: <542085@nixpkgs.nixlore.dev> <542085.patch.fcee1c6ba31b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542085#discussion_r3753723030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipu7-camera-bins/package.nix b/pkgs/by-name/ip/ipu7-camera-bins/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      lib \
> +      include \
> +      $out/
> +
> +    # REVIEW file exists now
> +    # There is no LICENSE file in the src
> +    # install -m 0644 -D LICENSE $out/share/doc/LICENSE
> +

```suggestion
```

That file would collide anyhow and nixpkgs relies on meta.license

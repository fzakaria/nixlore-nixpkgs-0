From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidtime-desktop: init at 0.0.42
Date: Thu, 24 Jul 2025 14:03:22 +0000
Message-ID: <426985.rc2228621224@nixpkgs.nixlore.dev>
In-Reply-To: <426985.patch.036b6bcfb0e6@nixpkgs.nixlore.dev>
References: <426985@nixpkgs.nixlore.dev> <426985.patch.036b6bcfb0e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426985#discussion_r2228621224
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solidtime-desktop/package.nix b/pkgs/by-name/so/solidtime-desktop/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  makeCacheWritable = true;
> +
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
> +
> +  postInstall = ''
> +    mkdir -p $out/opt
> +    cp -a . $out/opt/solidtime-desktop

```suggestion
    cp -a . $out/share/solidtime-desktop
```

Might be better

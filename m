From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 2026.516.143833 -> 2026.914.233613
Date: Wed, 01 Jul 2026 19:16:49 +0000
Message-ID: <533497.rc3508492533@nixpkgs.nixlore.dev>
In-Reply-To: <533497.patch.67d12d232283@nixpkgs.nixlore.dev>
References: <533497@nixpkgs.nixlore.dev> <533497.patch.67d12d232283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533497#discussion_r3508492533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
> @@ -300,10 +303,14 @@ stdenv'.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  # allow Sunshine to find libvulkan
> -  postFixup = lib.optionalString cudaSupport ''
> +  # wrapQtAppsHook would wrap sunshine on its own; opt out so we add the Qt env
> +  # and the cuda vulkan path in a single wrapper pass

```suggestion
```

that's a very common thing to do

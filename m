From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Fri, 06 Feb 2026 14:02:25 +0000
Message-ID: <486412.rc2774312733@nixpkgs.nixlore.dev>
In-Reply-To: <486412.rc2774260337@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev> <486412.rc2774260337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#discussion_r2774312733
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    pnpmConfigHook
> +    pnpm_10
> +    wails
> +  ];
> +
> +  proxyVendor = true;
> +
> +  env = {

https://github.com/NixOS/nixpkgs/blob/e6eae2ee2110f3d31110d5c222cd395303343b08/pkgs/by-name/sa/satisfactorymodmanager/package.nix#L58-L76

as you can see on `satisfactorymodmanager` package this is an hack to avoid buildGoModule conflicting with `fetchPnpmDeps`

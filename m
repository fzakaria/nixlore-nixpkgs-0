From: "Blui42" <Blui42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginxModules: mark as broken / remove some
Date: Sun, 02 Aug 2026 15:31:53 +0000
Message-ID: <548381.rc3699529948@nixpkgs.nixlore.dev>
In-Reply-To: <548381.patch.bd6a0be6fdad@nixpkgs.nixlore.dev>
References: <548381@nixpkgs.nixlore.dev> <548381.patch.bd6a0be6fdad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548381#discussion_r3699529948
X-GitHub-Login: Blui42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules/lua-upstream/package.nix b/pkgs/servers/http/nginx/modules/lua-upstream/package.nix
> @@ -26,5 +26,6 @@ mkNginxPlugin (finalAttrs: {
>      homepage = "https://github.com/openresty/lua-upstream-nginx-module";
>      license = lib.licenses.bsd2;
>      maintainers = [ ];
> +    broken = true; # Build againwst nginx fails

```suggestion
    broken = true; # Build against nginx fails
```

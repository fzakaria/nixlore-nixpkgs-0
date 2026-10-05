From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliyun-cli: 3.4.11 -> 3.5.1
Date: Mon, 05 Oct 2026 20:11:35 +0000
Message-ID: <568922.rc4188276528@nixpkgs.nixlore.dev>
In-Reply-To: <568922.patch.8285cc4a409d@nixpkgs.nixlore.dev>
References: <568922@nixpkgs.nixlore.dev> <568922.patch.8285cc4a409d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568922#discussion_r4188276528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/aliyun-cli/package.nix b/pkgs/by-name/al/aliyun-cli/package.nix
> @@ -22,6 +22,16 @@ buildGoModule (finalAttrs: {
>  
>    subPackages = [ "main" ];
>  
> +  # Build like upstream's release artifacts: bake the OpenAPI metadata into the
> +  # binary. The default "dev" build resolves the metadata from
> +  # $ALIYUN_CLI_META_DIR or ./aliyun-openapi-meta at runtime and panics in
> +  # meta.LoadRepository() when neither is present.

```suggestion
  # Build like upstream's release artifacts: bake the OpenAPI metadata into the binary.
```

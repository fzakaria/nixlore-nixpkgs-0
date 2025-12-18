From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-zip: init at 0.7.2
Date: Thu, 18 Dec 2025 07:20:49 +0000
Message-ID: <471827.rc2629881859@nixpkgs.nixlore.dev>
In-Reply-To: <471827.patch.b00b1bbc6900@nixpkgs.nixlore.dev>
References: <471827@nixpkgs.nixlore.dev> <471827.patch.b00b1bbc6900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471827#discussion_r2629881859
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuse-zip/package.nix b/pkgs/by-name/fu/fuse-zip/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  # Missing TCL libraries in Nixpkgs and I don't understand how to get them working
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://bitbucket.org/agalanin/fuse-zip/";
> +    changelog = "https://bitbucket.org/agalanin/fuse-zip/src/${finalAttrs.version}/changelog";
> +    description = "FUSE filesystem to mount ZIP archives with write support";

```suggestion
    description = "FUSE filesystem for mounting ZIP archives with write support";
```

From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciphey: init at 0.12.1
Date: Sat, 19 Sep 2026 17:58:50 +0000
Message-ID: <564949.rc4054125349@nixpkgs.nixlore.dev>
In-Reply-To: <564949.patch.9af2f8eaadcb@nixpkgs.nixlore.dev>
References: <564949@nixpkgs.nixlore.dev> <564949.patch.9af2f8eaadcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564949#discussion_r4054125349
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/ciphey/package.nix b/pkgs/by-name/ci/ciphey/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
> +    RUSTONIG_SYSTEM_LIBONIG = true;
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +
> +  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
  __darwinAllowLocalNetworking = true;

  passthru.updateScript = nix-update-script { };
```

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json-sort: init at 0.1.1
Date: Fri, 17 Apr 2026 11:10:23 +0000
Message-ID: <510842.rc3099804066@nixpkgs.nixlore.dev>
In-Reply-To: <510842.patch.c86aa6ed9b35@nixpkgs.nixlore.dev>
References: <510842@nixpkgs.nixlore.dev> <510842.patch.c86aa6ed9b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510842#discussion_r3099804066
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json-sort/package.nix b/pkgs/by-name/js/json-sort/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  cargoHash = "sha256-jnuy00eE0/AaZXURjGRt7WPTLcVY4Hl45AuoR04gqRY=";
> +
> +  dontUseCargoParallelTests = true;
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```

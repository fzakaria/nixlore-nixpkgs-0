From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo: init at 2026.5.12
Date: Mon, 01 Jun 2026 10:04:45 +0000
Message-ID: <526577.rc3333271947@nixpkgs.nixlore.dev>
In-Reply-To: <526577.patch.30991addb16d@nixpkgs.nixlore.dev>
References: <526577@nixpkgs.nixlore.dev> <526577.patch.30991addb16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526577#discussion_r3333271947
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxedo/package.nix b/pkgs/by-name/tu/tuxedo/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +      "$HOME" \
> +      "$XDG_CONFIG_HOME" \
> +      "$XDG_CACHE_HOME" \
> +      "$XDG_STATE_HOME"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +

```suggestion
doInstallCheck = true;
nativeInstallCheckInputs = [ versionCheckHook ];
```
Shouldn't we use versionCheckHook?

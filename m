From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Mon, 11 Aug 2025 13:10:24 +0000
Message-ID: <432632.rc2266716144@nixpkgs.nixlore.dev>
In-Reply-To: <432632.r3105789426@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev> <432632.r3105789426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r2266716144
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evcxr-jupyter/package.nix b/pkgs/by-name/ev/evcxr-jupyter/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    if [ ! -x "$out/bin/evcxr_jupyter" ]; then
> +      exit 1
> +    fi
> +    runHook postInstallCheck
> +  '';
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```

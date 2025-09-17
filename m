From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.navbar-card: init at 0.18.1
Date: Wed, 17 Sep 2025 20:55:24 +0000
Message-ID: <441658.rc2356763447@nixpkgs.nixlore.dev>
In-Reply-To: <441658.patch.8faddff2c4d7@nixpkgs.nixlore.dev>
References: <441658@nixpkgs.nixlore.dev> <441658.patch.8faddff2c4d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441658#discussion_r2356763447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      runHook postInstall
> +    '';
> +
> +    # Required else we get errors that our fixed-output derivation references store paths
> +    dontFixup = true;
> +
> +    outputHash = "sha256-enQSr+HAnoIk2NiuKDx4fmFnIrG0tg23QImicQqDgpk=";
> +    outputHashAlgo = "sha256";

```suggestion
```

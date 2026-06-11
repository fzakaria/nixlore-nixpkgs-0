From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iqmol: init at 3.2.2
Date: Thu, 11 Jun 2026 18:13:03 +0000
Message-ID: <522151.rc3398127765@nixpkgs.nixlore.dev>
In-Reply-To: <522151.patch.3dc972d899e4@nixpkgs.nixlore.dev>
References: <522151@nixpkgs.nixlore.dev> <522151.patch.3dc972d899e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522151#discussion_r3398127765
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iq/iqmol/package.nix b/pkgs/by-name/iq/iqmol/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A molecular builder and visualization package";

```suggestion
    description = "Molecular builder and visualization package";
```

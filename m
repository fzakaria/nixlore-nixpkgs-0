From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kr106: init to 2.5.13
Date: Wed, 17 Jun 2026 12:40:34 +0000
Message-ID: <532108.rc3428160075@nixpkgs.nixlore.dev>
In-Reply-To: <532108.patch.8a8fb0c6e482@nixpkgs.nixlore.dev>
References: <532108@nixpkgs.nixlore.dev> <532108.patch.8a8fb0c6e482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532108#discussion_r3428160075
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kr106/package.nix b/pkgs/by-name/kr/kr106/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  doInstallCheck = true;

```suggestion
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;
```
If applicable.

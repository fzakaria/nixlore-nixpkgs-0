From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envq: init at 0.1.3
Date: Fri, 08 May 2026 14:35:45 +0000
Message-ID: <511164.rc3209371376@nixpkgs.nixlore.dev>
In-Reply-To: <511164.patch.c4d6a884b12d@nixpkgs.nixlore.dev>
References: <511164@nixpkgs.nixlore.dev> <511164.patch.c4d6a884b12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511164#discussion_r3209371376
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envq/package.nix b/pkgs/by-name/en/envq/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  '';
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
> +  versionCheckProgramArg = "--version";

```suggestion
```
Don't think that's required, the defaults values seems to work

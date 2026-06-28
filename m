From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keto: run upstream test suite
Date: Sun, 28 Jun 2026 16:23:24 +0000
Message-ID: <502025.rc3488176610@nixpkgs.nixlore.dev>
In-Reply-To: <502025.patch.dd0f81ecb061@nixpkgs.nixlore.dev>
References: <502025@nixpkgs.nixlore.dev> <502025.patch.dd0f81ecb061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502025#discussion_r3488176610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keto/package.nix b/pkgs/by-name/ke/keto/package.nix
> @@ -1,48 +1,84 @@
> [...]
> +    export version='${finalAttrs.src.tag}'
> +  '';
> +  checkFlags = [
> +    "-short"
> +  ];
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "version" ];

```suggestion
  versionCheckProgramArg = [ "version" ];

```

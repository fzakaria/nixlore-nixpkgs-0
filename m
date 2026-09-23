From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudfoundry-cli: Add install check
Date: Wed, 23 Sep 2026 20:31:08 +0000
Message-ID: <565873.rc4087003216@nixpkgs.nixlore.dev>
In-Reply-To: <565873.patch.40edd9e09f77@nixpkgs.nixlore.dev>
References: <565873@nixpkgs.nixlore.dev> <565873.patch.40edd9e09f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565873#discussion_r4087003216
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudfoundry-cli/package.nix b/pkgs/by-name/cl/cloudfoundry-cli/package.nix
> @@ -41,6 +42,14 @@ buildGoModule (finalAttrs: {
> [...]
>  
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  versionCheckProgramArg = "--version";

```suggestion
```
This is the argument used by default.

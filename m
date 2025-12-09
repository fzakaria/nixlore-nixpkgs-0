From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] marksman: 2024-12-18 -> 2025-11-30
Date: Tue, 09 Dec 2025 09:10:26 +0000
Message-ID: <465158.rc2601728406@nixpkgs.nixlore.dev>
In-Reply-To: <465158.patch.d0028abcb760@nixpkgs.nixlore.dev>
References: <465158@nixpkgs.nixlore.dev> <465158.patch.d0028abcb760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465158#discussion_r2601728406
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marksman/package.nix b/pkgs/by-name/ma/marksman/package.nix
> @@ -28,21 +31,19 @@ buildDotnetModule rec {
> [...]
> -      command = "marksman --version";
> -    };
>    };
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
>    meta = with lib; {

Nit:
```suggestion
  meta = {
```

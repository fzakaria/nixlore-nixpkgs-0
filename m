From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixoscope: 0-unstable-2026-03-05 -> 0.1.0
Date: Sat, 14 Mar 2026 14:55:28 +0000
Message-ID: <499815.rc2935376175@nixpkgs.nixlore.dev>
In-Reply-To: <499815.patch.1ac0a6bf3aa9@nixpkgs.nixlore.dev>
References: <499815@nixpkgs.nixlore.dev> <499815.patch.1ac0a6bf3aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499815#discussion_r2935376175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixoscope/package.nix b/pkgs/by-name/ni/nixoscope/package.nix
> @@ -23,6 +26,18 @@ python3Packages.buildPythonPackage {
>      graphviz
>    ];
>  
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  nativeCheckInputs = with python3Packages; [
> +    unittestCheckHook

```suggestion
    pytestCheckHook
```
pytest is compatible, newer and better

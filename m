From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netexec: refactored code
Date: Sat, 28 Nov 2026 15:11:30 +0000
Message-ID: <509598.rc4727598698@nixpkgs.nixlore.dev>
In-Reply-To: <509598.rc4727386799@nixpkgs.nixlore.dev>
References: <509598@nixpkgs.nixlore.dev> <509598.rc4727386799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509598#discussion_r4727598698
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netexec/package.nix b/pkgs/by-name/ne/netexec/package.nix
> @@ -101,14 +81,25 @@ python.pkgs.buildPythonApplication (finalAttrs: {
> [...]
> +    with python3.pkgs;
> +    [ pytestCheckHook ]
> +    ++ [
> +      writableTmpDirAsHomeHook
> +      versionCheckHook
> +    ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;

added modernization to the commit message

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Mon, 16 Nov 2026 12:24:40 +0000
Message-ID: <586824.rc4585672169@nixpkgs.nixlore.dev>
In-Reply-To: <586824.rc4585359859@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.rc4585359859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4585672169
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
> @@ -118,45 +135,63 @@ buildPythonPackage (finalAttrs: {
> [...]
> -  ];
> -
>    pythonImportsCheck = [
>      "datalab"
>    ];
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook

> Thanks didn't know that, I'll still keep `nativeInstallCheckInputs` as that is logically correct.

Not too bothering me, but I will insist that `doInstallCheck = true;` is redundant.

From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikit: fix version
Date: Fri, 26 Jun 2026 04:11:26 +0000
Message-ID: <534557.rc3479083443@nixpkgs.nixlore.dev>
In-Reply-To: <534557.rc3477974667@nixpkgs.nixlore.dev>
References: <534557@nixpkgs.nixlore.dev> <534557.rc3477974667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534557#discussion_r3479083443
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
> @@ -93,17 +99,22 @@ buildPythonApplication (finalAttrs: {
>      cd test/units
>    '';
>  
> +  doInstallCheck = true;
> +  versionCheckProgramArg = [ "--version" ];
> +  nativeInstallCheckInputs = [ versionCheckHook ];

Thanks. pushed.

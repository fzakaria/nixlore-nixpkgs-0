From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typeshare: add nix-update-script
Date: Thu, 07 May 2026 11:28:42 +0000
Message-ID: <513124.rc3201064851@nixpkgs.nixlore.dev>
In-Reply-To: <513124.rc3196670216@nixpkgs.nixlore.dev>
References: <513124@nixpkgs.nixlore.dev> <513124.rc3196670216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513124#discussion_r3201064851
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typeshare/package.nix b/pkgs/by-name/ty/typeshare/package.nix
> @@ -30,6 +32,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        --zsh <($out/bin/typeshare completions zsh)
>    '';
> 
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "--version";

Good catch, fixed

From: "paulchen5" <paulchen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudfoundry-cli: Add install check
Date: Thu, 24 Sep 2026 08:57:36 +0000
Message-ID: <565873.rc4091733018@nixpkgs.nixlore.dev>
In-Reply-To: <565873.rc4087003216@nixpkgs.nixlore.dev>
References: <565873@nixpkgs.nixlore.dev> <565873.rc4087003216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565873#discussion_r4091733018
X-GitHub-Login: paulchen5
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

👍

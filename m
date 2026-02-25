From: "ItsAzM8" <ItsAzM8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fixed nv-fabricmanager Build Phases
Date: Wed, 25 Feb 2026 00:49:37 +0000
Message-ID: <487858.rc2850246024@nixpkgs.nixlore.dev>
In-Reply-To: <487858.rc2836370900@nixpkgs.nixlore.dev>
References: <487858@nixpkgs.nixlore.dev> <487858.rc2836370900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858#discussion_r2850246024
X-GitHub-Login: ItsAzM8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
> @@ -31,6 +33,8 @@ stdenv.mkDerivation rec {
>      inherit sha256;
>    };
>  
> +  nativeInstallCheckInputs = versionCheckHook;

You're absolutely right. Will get on this soon.

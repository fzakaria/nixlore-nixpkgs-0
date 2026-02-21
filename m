From: "ItsAzM8" <ItsAzM8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fixed nv-fabricmanager Build Phases
Date: Sat, 21 Feb 2026 05:13:29 +0000
Message-ID: <487858.rc2835844815@nixpkgs.nixlore.dev>
In-Reply-To: <487858.rc2807657529@nixpkgs.nixlore.dev>
References: <487858@nixpkgs.nixlore.dev> <487858.rc2807657529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858#discussion_r2835844815
X-GitHub-Login: ItsAzM8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
> @@ -7,6 +7,8 @@ nvidia_x11: sha256:
>    patchelf,
>    zlib,
>    glibc,
> +  versionCheckHook,
> +  doInstallCheck ? true,

No real reason to be honest. I'd seen it before elsewhere (couldn't tell you where). Will remove.

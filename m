From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fixed nv-fabricmanager Build Phases
Date: Sat, 14 Feb 2026 16:29:12 +0000
Message-ID: <487858.rc2807657529@nixpkgs.nixlore.dev>
In-Reply-To: <487858.patch.554e2e076720@nixpkgs.nixlore.dev>
References: <487858@nixpkgs.nixlore.dev> <487858.patch.554e2e076720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858#discussion_r2807657529
X-GitHub-Login: doronbehar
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

What is the reason to make this configurable?

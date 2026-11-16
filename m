From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-media-driver: allow disabling unfree code, fix license
Date: Mon, 16 Nov 2026 14:40:14 +0000
Message-ID: <587674.rc4587130137@nixpkgs.nixlore.dev>
In-Reply-To: <587674.patch.0de1c21f454f@nixpkgs.nixlore.dev>
References: <587674@nixpkgs.nixlore.dev> <587674.patch.0de1c21f454f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587674#discussion_r4587130137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
> @@ -146,6 +146,20 @@ Modern Intel GPUs use the iHD driver, which can be installed with:
>  { hardware.graphics.extraPackages = [ intel-media-driver ]; }
>  ```
>  
> +Note that this package includes nonfree render kernels by default. If you
> +prefer, and you're willing to forgo any extra functionality provided by these

forgo? I don't know that word 😅

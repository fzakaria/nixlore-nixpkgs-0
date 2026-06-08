From: "BlackOutedMind" <BlackOutedMind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: Not working correctly
Date: Mon, 08 Jun 2026 16:11:23 +0000
Message-ID: <524342.c4650970370@nixpkgs.nixlore.dev>
In-Reply-To: <524342@nixpkgs.nixlore.dev>
References: <524342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524342#issuecomment-4650970370
X-GitHub-Login: BlackOutedMind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I recently upgraded to NixOS 26.05 and I started having a lot of issues relating to games randomly crashing when they weren't having issues, rebooting the system to the previous generation where the system versions is 25.11, the issues disappeared. I am glad to provide any necessary information to help collaborate. As a new NixOS user I am still learning on what else I could blame on and how to debug these specific issues. 
System information: 
``` 
- system: `"x86_64-linux"`
 - host os: `Linux 7.0.9-zen2, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"home-manager, nixos-25.11"`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`
nvidia-smi --version:
NVIDIA-SMI version  : 595.71.05
NVML version        : 595.71
DRIVER version      : 595.71.05
CUDA Version        : 13.2

```

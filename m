From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11: missing egl_external_platform.d JSON files
Date: Thu, 28 May 2026 18:14:38 +0000
Message-ID: <525152.c4566966689@nixpkgs.nixlore.dev>
In-Reply-To: <525152@nixpkgs.nixlore.dev>
References: <525152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525152#issuecomment-4566966689
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://github.com/NixOS/nixpkgs/blob/nixos-26.05/nixos/modules/hardware/video/nvidia.nix#L468 and evaluating it locally shows that it should be producing the correct configuration for this to work.

Could you load your nixos configuration in `nix repl` and see if `hardware.graphics.extraPackages` contains a ``nvidia-egl-external-platforms`  derivation?

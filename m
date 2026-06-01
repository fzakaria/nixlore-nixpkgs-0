From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11: patched Discord Canary NVENC screenshare regresses after NVIDIA kernel-modules refactor
Date: Mon, 01 Jun 2026 19:30:11 +0000
Message-ID: <523958.c4595809180@nixpkgs.nixlore.dev>
In-Reply-To: <523958@nixpkgs.nixlore.dev>
References: <523958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523958#issuecomment-4595809180
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/manual/nixpkgs/stable/release-notes#sec-nixpkgs-release-26.05-incompatibilities

> The default NVIDIA drivers no longer support Maxwell (GTX 1xxx) or older GPUs. Pin the nvidia package to config.boot.kernelPackages.nvidiaPackages.legacy_580 for continued support.

It makes sense that the driver does not work, since it is unusupported.

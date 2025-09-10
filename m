From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: fix install script when using Xen with EFI (#441473)
Date: Wed, 10 Sep 2025 11:34:48 +0000
Message-ID: <441644.c3274553061@nixpkgs.nixlore.dev>
In-Reply-To: <441644@nixpkgs.nixlore.dev>
References: <441644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441644#issuecomment-3274553061
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fix works, xen just triple faults on my system, but that seems to be a different problem.

Yeah this is what's so tricky about Xen tbh - and why we've had trouble setting up automated testing, it's super picky about hardware. Probably some combination of parameters on the Xen and dom0 kernel side would get it booting on your hardware but it's sometimes down to the microcode revision level whether or not it will boot on certain CPUs. Thanks for testing!

From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/udev, nixos/stage-1: `hardware.firmwareCompression` and `boot.initrd.compressor` should default based on actual kernel capabilities, not just version
Date: Fri, 22 May 2026 16:58:35 +0000
Message-ID: <523074.c4520890102@nixpkgs.nixlore.dev>
In-Reply-To: <523074@nixpkgs.nixlore.dev>
References: <523074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523074#issuecomment-4520890102
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that we are able to cater to all kinds of funky kernel configs. I don't feel that it's unreasonable to have to set such options yourself if you disable stuff in your kernel.

That being said, I also wouldn't be opposed to it if it doesn't add too much complexity.

From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/udev, nixos/stage-1: `hardware.firmwareCompression` and `boot.initrd.compressor` should default based on actual kernel capabilities, not just version
Date: Fri, 22 May 2026 17:15:48 +0000
Message-ID: <523074.c4521055712@nixpkgs.nixlore.dev>
In-Reply-To: <523074@nixpkgs.nixlore.dev>
References: <523074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523074#issuecomment-4521055712
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof. I was aware the general case got messy but I was not aware it was _that_ bad.

Making eval-time kernel configuration inspection more reliable is something I might be interested in helping out with to some extent.  Are there other people working on it already?

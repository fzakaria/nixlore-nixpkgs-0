From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Wed, 03 Sep 2025 00:05:34 +0000
Message-ID: <439700.c3247189894@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3247189894
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jfly and I have tested that this works on a few different aarch64 devices booting via the ESP in the ISO. We considered moving the option either at `boot.loader.installDeviceTree` or at `boot.loader.efi.installDeviceTree`, and were convinced that the latter was the best option for now since it is currently only being used in a UEFI context.

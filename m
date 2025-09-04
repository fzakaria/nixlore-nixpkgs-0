From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Thu, 04 Sep 2025 06:19:03 +0000
Message-ID: <439700.c3252093399@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3252093399
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> using boot.loader.loadDeviceTree replace boot.loader.generic-extlinux-compatible.useGenerationDeviceTree

Good find! Ok, so I think it would be good to move forward with `boot.loader.loadDeviceTree`. Based on what I can see, it should be a drop-in replacement for `boot.loader.generic-extlinux-compatible.useGenerationDeviceTree`, and we can add one more commit to this PR that does that work. With that change in place, the grub-related changes in https://github.com/NixOS/nixpkgs/pull/403746 can point to the new option. Does that sound good?

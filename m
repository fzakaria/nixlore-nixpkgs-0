From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Sat, 06 Sep 2025 22:08:33 +0000
Message-ID: <439700.c3263248869@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3263248869
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The default value for boot.loader.loadDeviceTree is "with config.hardware.deviceTree; enable && name != null;" , which will evaluate to false when making a generic ISO image. do we need to manualy set it to false in aarch64 ISO settings.

Yes! That's what I mentioned in the previous comment

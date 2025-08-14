From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.deviceTree: mention nixos-hardware for a better raspberrypi implementation
Date: Thu, 14 Aug 2025 07:42:04 +0000
Message-ID: <432917.c3187315000@nixpkgs.nixlore.dev>
In-Reply-To: <432917@nixpkgs.nixlore.dev>
References: <432917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432917#issuecomment-3187315000
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for sharing @i-can-not-program . I will follow that issue and figure out a solution for myself. Indeed since this is a very RPI specific issue, it'd be better to focus on the implementation there. I still think though that it'd have been nice if the Nixpkgs docs have contained raspberry pi specific recommendation to use nixos-hardware for device tree parameters - The raspberry pi is already sort of mentioned in the docs as an example here:

https://github.com/NixOS/nixpkgs/blob/aa6eab08d9f79f2318b465c0667a1f6600607bab/nixos/modules/hardware/device-tree.nix#L38-L50

Hence I changed the title of this issue to reflect that.

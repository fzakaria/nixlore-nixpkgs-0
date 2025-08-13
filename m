From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.deviceTree: mention nixos-hardware for a better raspberrypi implementation
Date: Wed, 13 Aug 2025 07:48:15 +0000
Message-ID: <432917.c3182601056@nixpkgs.nixlore.dev>
In-Reply-To: <432917@nixpkgs.nixlore.dev>
References: <432917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432917#issuecomment-3182601056
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So do I understand correctly that on NixOS we use our own written tool [`apply_overlays.py`](https://github.com/NixOS/nixpkgs/blob/dd8ba8fdf543395c1066b432a4c7f0202f561672/pkgs/os-specific/linux/device-tree/apply_overlays.py#L39-L58) where specifically for Raspberry Pi there are tools that do similar operations at [raspberrypi/utils](https://github.com/raspberrypi/utils)? Are we sure these tools can't be used for any device? Seems much more elegant IMO then maintaining our own script.

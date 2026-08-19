From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libfprint-2-tod1-goodix
Date: Wed, 19 Aug 2026 13:21:01 +0000
Message-ID: <548503.c5342724120@nixpkgs.nixlore.dev>
In-Reply-To: <548503@nixpkgs.nixlore.dev>
References: <548503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548503#issuecomment-5342724120
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incredibly strange indeed.

* It's useful to know of the two different versions (I thought they were different drivers from the same vendor, not the same driver with different versions).
* Perhaps that means that an older version (or a different package for compatibility) exists in the AUR which still supports 533c.
* I think it would be a good idea to hunt for that version and grab its download URL, so that we lose the dependency on Launchpad, given it seems to be incredibly unreliable.
* Launchpad is working for my home wifi currently (my ISP goes through Vocus in Australia), and seems to work on cellular too (my provider goes through Telstra), but it was broken for my home wifi in the past.
* Could it also be worthwhile renaming the `libfprint-2-tod1-goodix` package to make it clear it is for the `533c` reader, not the `550a` reader? Given they seem to be dropping and adding device compatibility between version changes, it could be a good idea to set up package naming to reflect the device support. We could have a package for each device type which follows the maximum version of the driver that still supports that device.

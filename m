From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.deviceTree: mention nixos-hardware for a better raspberrypi implementation
Date: Wed, 13 Aug 2025 07:59:15 +0000
Message-ID: <432917.c3182640242@nixpkgs.nixlore.dev>
In-Reply-To: <432917@nixpkgs.nixlore.dev>
References: <432917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432917#issuecomment-3182640242
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. So basically in order to set device tree parameters like them we have to add this feature to our `apply_overlays.py`, and we might get a clue how to do it by looking at [the source code of `dtmerge`](https://github.com/raspberrypi/utils/tree/master/dtmerge)?

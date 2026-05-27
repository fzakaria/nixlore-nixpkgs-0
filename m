From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.new_feature: 590.48.01 -> 610.43.02
Date: Wed, 27 May 2026 12:40:08 +0000
Message-ID: <524509.r4372393529@nixpkgs.nixlore.dev>
In-Reply-To: <524509@nixpkgs.nixlore.dev>
References: <524509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524509#pullrequestreview-4372393529
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Turns out this adds `firmware/ucodes*.bin` files to the driver, which aren't being packaged.

```
firmware/gsp_tu10x.bin 0444 FIRMWARE INHERIT_PATH_DEPTH:1 MODULE:gsp
firmware/ucodes_tu10x.bin 0444 FIRMWARE INHERIT_PATH_DEPTH:1 MODULE:gsp
firmware/gsp_ga10x.bin 0444 FIRMWARE INHERIT_PATH_DEPTH:1 MODULE:gsp
firmware/ucodes_ga10x.bin 0444 FIRMWARE INHERIT_PATH_DEPTH:1 MODULE:gsp
```

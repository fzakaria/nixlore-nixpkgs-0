From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nrfutil: 7.13.0 -> 8.1.1, package all installables
Date: Sun, 14 Sep 2025 15:12:36 +0000
Message-ID: <440671.c3289621866@nixpkgs.nixlore.dev>
In-Reply-To: <440671@nixpkgs.nixlore.dev>
References: <440671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440671#issuecomment-3289621866
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4  Check these 4 commits and they worked on x86_64. Will boot the arm64 and check there as well

```
./result/bin/nrfutil device device-info
serial_number: 001057750274
	boardVersion: PCA10156
	deviceFamily: NRF54L_FAMILY
	deviceName: nRF54L15
	deviceVersion: NRF54L15_xxAA_REV2
	jlinkObFirmwareVersion: J-Link OB-nRF5340-NordicSemi compiled Feb 11 2025 17:15:35
```

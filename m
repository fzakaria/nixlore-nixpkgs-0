From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nrfutil: binary not patched to run
Date: Fri, 29 Aug 2025 20:22:52 +0000
Message-ID: <437836.c3238182610@nixpkgs.nixlore.dev>
In-Reply-To: <437836@nixpkgs.nixlore.dev>
References: <437836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437836#issuecomment-3238182610
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expected outcome should be (from Debian docker image):
```
./nrfutil device device-info
serial_number: XXXXXXXXXXX
	boardVersion: PCA10156
	deviceFamily: NRF54L_FAMILY
	deviceName: nRF54L15
	deviceVersion: NRF54L15_xxAA_REV2
	jlinkObFirmwareVersion: J-Link OB-nRF5340-NordicSemi compiled Feb 11 2025 17:15:35
```

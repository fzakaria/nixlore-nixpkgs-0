From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypi-eeprom: 2026.05.17-2711-0138c0 -> 2026.09.25-2712
Date: Thu, 08 Oct 2026 22:21:24 +0000
Message-ID: <568814.c6070206734@nixpkgs.nixlore.dev>
In-Reply-To: <568814@nixpkgs.nixlore.dev>
References: <568814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568814#issuecomment-6070206734
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating and rebooting my Pi 4, I could not run rpi-eeprom-update again. After reading https://github.com/raspberrypi/rpi-eeprom/issues/897, I updated the firmware to the latest version using https://github.com/NixOS/nixpkgs/pull/556169, everything worked again.

So this seems to be working as intended.

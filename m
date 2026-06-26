From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow to pass extra initrd archives to the bootloader
Date: Fri, 26 Jun 2026 10:43:32 +0000
Message-ID: <534265.c4808793912@nixpkgs.nixlore.dev>
In-Reply-To: <534265@nixpkgs.nixlore.dev>
References: <534265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534265#issuecomment-4808793912
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reworded the commit message (making it clear there's also device-specific calibration files, not just generic firmware.

I ran the VM tests another time, this time on aarch64-linux, and confirmed they still work.

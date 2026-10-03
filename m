From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: 1.6.1 -> 2.0.0
Date: Sat, 03 Oct 2026 08:25:59 +0000
Message-ID: <569446.c5967164051@nixpkgs.nixlore.dev>
In-Reply-To: <569446@nixpkgs.nixlore.dev>
References: <569446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569446#issuecomment-5967164051
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on an M2 macbook air and an M3 Max Macbook Pro. This fixed the detection of usb devices in u-boot on the M3 MBP.

Edit: including setting `customBoot = null` to check that it has a default image/I am testing the correct version.

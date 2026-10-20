From: "taki-sahli" <taki-sahli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Tue, 20 Oct 2026 20:54:39 +0000
Message-ID: <575192.c6301267631@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6301267631
X-GitHub-Login: taki-sahli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I update flake.lock and I got this build error also:
       > created 292 symlinks in user environment
       > structuredAttrs is enabled
       > kernel version is 6.18.57
       > cat: kernel/drivers/net/ethernet/realtek/r8125.ko.cer: No such file or directory

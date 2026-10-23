From: "r4ppz" <r4ppz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Fri, 23 Oct 2026 02:48:25 +0000
Message-ID: <575192.c6356180593@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6356180593
X-GitHub-Login: r4ppz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same issue with acer-wmi-battery:
```sh
❯ nix log /nix/store/698hrri9i39hxjp03q6x4ynsw0q5avqr-linux-7.3-modules.drv
structuredAttrs is enabled
created 217 symlinks in user environment
structuredAttrs is enabled
kernel version is 7.3.0
cat: kernel/drivers/platform/x86/acer-wmi-battery.ko.cer: No such file or directory
```

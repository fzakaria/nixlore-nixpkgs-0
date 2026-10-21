From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Wed, 21 Oct 2026 15:43:01 +0000
Message-ID: <575192.c6320051611@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6320051611
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one more, `kvmfr` (from nixpkgs `linuxKernel.packages.linux_ver.kvmfr`)

```text 
       Last 5 log lines:
       > structuredAttrs is enabled
       > created 195 symlinks in user environment
       > structuredAttrs is enabled
       > kernel version is 6.18.57
       > cat: kernel/drivers/misc/kvmfr.ko.cer: No such file or directory
```

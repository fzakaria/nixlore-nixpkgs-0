From: "JustinLex" <JustinLex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kernel updates for 2026-05-15
Date: Mon, 18 May 2026 11:21:45 +0000
Message-ID: <520443.c4477149587@nixpkgs.nixlore.dev>
In-Reply-To: <520443@nixpkgs.nixlore.dev>
References: <520443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520443#issuecomment-4477149587
X-GitHub-Login: JustinLex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernel 7.0.7 and 7.0.8 have a regression for mediatek bluetooth drivers:

```
Bluetooth: hci0: Failed to send wmt func ctrl (-22)
```

https://bbs.archlinux.org/viewtopic.php?id=313561

This affects Framework 13 AMD 7040 series laptops, and I believe all AMD framework devices.

Fixed patch (merged to bluetooth-next branch on May 11th):
https://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-next.git/commit/?id=162b1adeb057

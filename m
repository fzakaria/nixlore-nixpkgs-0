From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks: 2.11.0 -> 2.11.1
Date: Thu, 26 Feb 2026 03:41:30 +0000
Message-ID: <494134.c3963774334@nixpkgs.nixlore.dev>
In-Reply-To: <494134@nixpkgs.nixlore.dev>
References: <494134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494134#issuecomment-3963774334
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried a couple of commands:

```
> ./result/bin/udiskctl monitor
> ./result/bin/udiskctl dump

./result/bin/udisksctl unmount -b /dev/sda1
Unmounted /dev/sda1.
> ./result/bin/udisksctl mount -b /dev/sda1
Mounted /dev/sda1 at /run/media/zoid/RPI-RP2
```

seems all working fine.

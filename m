From: "hhei48" <hhei48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: bluetooth unusable
Date: Mon, 30 Nov 2026 07:24:37 +0000
Message-ID: <584582.c7271700375@nixpkgs.nixlore.dev>
In-Reply-To: <584582@nixpkgs.nixlore.dev>
References: <584582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584582#issuecomment-7271700375
X-GitHub-Login: hhei48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try enabling all firmware.
```
hardware.enableAllFirmware = true;
nixpkgs.config.allowUnfree = true;
```

My wifi and bluetooth is also very wonkey with NixOS. I had to downgrade my Linux kernel version because the wifi firmware does not work well on the latest kernel (AX203). I swapped to a AX211 to get much better performance and stability.

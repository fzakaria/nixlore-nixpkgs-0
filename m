From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware regression: MediaTek mt7921e WiFi broken
Date: Thu, 09 Oct 2025 14:43:40 +0000
Message-ID: <444538.c3386195071@nixpkgs.nixlore.dev>
In-Reply-To: <444538@nixpkgs.nixlore.dev>
References: <444538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444538#issuecomment-3386195071
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can folks affected by this please try https://lore.kernel.org/linux-mediatek/20251009020158.1923429-1-mingyen.hsieh@mediatek.com/T/#u ?

```
❯ journalctl --dmesg | rg mt7921e
Oct 09 22:39:39 nixos kernel: mt7921e 0000:01:00.0: ASIC revision: 79220010
Oct 09 22:39:39 nixos kernel: mt7921e 0000:01:00.0: HW/SW Version: 0x8a108a10, Build Time: 20250903123148a
Oct 09 22:39:39 nixos kernel: mt7921e 0000:01:00.0: WM Firmware Version: ____000000, Build Time: 20250903123243
Oct 09 22:39:40 nixos kernel: mt7921e 0000:01:00.0 wlp1s0: renamed from wlan0
```
LGTM

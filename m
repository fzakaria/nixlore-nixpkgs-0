From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Mon, 12 Jan 2026 16:48:00 +0000
Message-ID: <427528.c3739502443@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3739502443
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tazjin mine's a bit different (maybe cuz i'm using Resolved):
```log
янв 12 18:22:49 bong NetworkManager[1311]: <warn>  [1768234969.9754] device (p2p-dev-wlp2s0): error setting IPv4 forwarding to '0': Resource temporarily unavailable
янв 12 18:22:49 bong NetworkManager[1311]: <error> [1768234969.9762] device (wlp2s0): Couldn't initialize supplicant interface: Name owner lost
...
янв 12 18:22:50 bong wpa_supplicant[19408]: Successfully initialized wpa_supplicant
янв 12 18:22:50 bong kernel: Bluetooth: hci0: RTL: fw version 0x42d34e04
янв 12 18:22:53 bong ModemManager[10594]: <msg> [base-manager] couldn't check support for device '/sys/devices/pci0000:00/0000:00:02.2/0000:02:00.0': not supported by any plugin
янв 12 18:22:54 bong systemd[1]: systemd-rfkill.service: Deactivated successfully.
янв 12 18:22:59 bong systemd[1]: NetworkManager-dispatcher.service: Deactivated successfully.
янв 12 18:22:59 bong NetworkManager[1311]: <warn>  [1768234979.7970] device (wlp2s0): re-acquiring supplicant interface (#1).
янв 12 18:22:59 bong NetworkManager[1311]: <warn>  [1768234979.8246] device (p2p-dev-wlp2s0): error setting IPv4 forwarding to '0': Resource temporarily unavailable
```

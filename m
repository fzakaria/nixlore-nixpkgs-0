From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Mon, 12 Jan 2026 13:16:06 +0000
Message-ID: <427528.c3738503521@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3738503521
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anybody else running into issues like
```
янв 12 15:57:48 khamovnik systemd[1]: Started Network Manager.
янв 12 15:57:48 khamovnik NetworkManager[2033]: <error> [1768222668.1949] device (wlp0s20f3): Couldn't initialize supplicant interface: GDBus.Error:fi.w1.wpa_supplicant1.UnknownError: wpa_supplicant couldn't grab this interface.
янв 12 15:57:58 khamovnik NetworkManager[2033]: <warn>  [1768222678.1351] device (wlp0s20f3): re-acquiring supplicant interface (#1).
```
after this change?

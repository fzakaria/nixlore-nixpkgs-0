From: "sokai" <sokai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: allow fwupd-refresh user to refresh metadata via polkit
Date: Sat, 11 Jul 2026 14:14:44 +0000
Message-ID: <526476.c4946616725@nixpkgs.nixlore.dev>
In-Reply-To: <526476@nixpkgs.nixlore.dev>
References: <526476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526476#issuecomment-4946616725
X-GitHub-Login: sokai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 Thanks for your fast reply!

```
$  nixos-version
26.05.20260603.6b31628 (Yarara)

$ journalctl -u fwupd-refresh.service -W --no-pager -b
Jul 11 14:09:11 systemd[1]: Starting Refresh fwupd metadata and update motd...
Jul 11 14:09:15 fwupdmgr[1997]: Idle…
Jul 11 14:09:15 fwupdmgr[1997]: Authenticating…
Jul 11 14:09:15 fwupdmgr[1997]: Updating lvfs
Jul 11 14:09:15 fwupdmgr[1997]: Idle…
Jul 11 14:09:15 fwupdmgr[1997]: Downloading…
Jul 11 14:09:16 fwupdmgr[1997]: Downloading…: 16,4%
Jul 11 14:09:16 fwupdmgr[1997]: Downloading…: 34,7%
Jul 11 14:09:16 fwupdmgr[1997]: Downloading…: 80,5%
Jul 11 14:09:16 fwupdmgr[1997]: Downloading…: 100,0%
Jul 11 14:09:16 fwupdmgr[1997]: Downloading…: 0,0%
Jul 11 14:09:16 fwupdmgr[1997]: Downloading…: 0,1%
[…]
Jul 11 14:09:16 fwupdmgr[1997]: Downloading…: 100,0%
Jul 11 14:09:16 fwupdmgr[1997]: Authenticating…: 100,0%
Jul 11 14:09:16 fwupdmgr[1997]: Failed to obtain auth
Jul 11 14:09:17 systemd[1]: fwupd-refresh.service: Main process exited, code=exited, status=1/FAILURE
Jul 11 14:09:17 systemd[1]: fwupd-refresh.service: Failed with result 'exit-code'.
Jul 11 14:09:17 systemd[1]: Failed to start Refresh fwupd metadata and update motd.
Jul 11 14:09:17 systemd[1]: fwupd-refresh.service: Consumed 596ms CPU time over 5.257s wall clock time, 24.5M memory peak, 13.3M read from disk, 1.8M incoming IP traffic, 35.1K outgoing IP traffic.
```

→ It seems (for me), 26.05 **is _affected_** … 🤔

KR

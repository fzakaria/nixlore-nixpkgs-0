From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/netbird: add SYSTEMD_UNIT to pick up logs in debug bundles
Date: Fri, 19 Sep 2025 08:51:43 +0000
Message-ID: <444043.c3311257696@nixpkgs.nixlore.dev>
In-Reply-To: <444043@nixpkgs.nixlore.dev>
References: <444043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444043#issuecomment-3311257696
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO:
```
Sep 19 10:50:03 brys netbird-priv[2306381]: 2025-09-19T10:50:03+02:00 ERRO client/internal/debug/debug.go:338: failed to add systemd logs: get systemd logs for netbird-priv: execute journalctl: exit status 1 (stderr: Hint: You are currently not seeing messages from other users and the system.
Sep 19 10:50:03 brys netbird-priv[2306381]:       Users in groups 'adm', 'systemd-journal', 'wheel' can see all messages.
Sep 19 10:50:03 brys netbird-priv[2306381]:       Pass -q to turn off this notice.
Sep 19 10:50:03 brys netbird-priv[2306381]: No journal files were opened due to insufficient permissions.
Sep 19 10:50:03 brys netbird-priv[2306381]: )
```

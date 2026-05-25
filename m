From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Mon, 25 May 2026 23:15:11 +0000
Message-ID: <517991.c4537907599@nixpkgs.nixlore.dev>
In-Reply-To: <517991@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#issuecomment-4537907599
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing this off of `nixosTests.tzpfms`:

```
machine # [   53.114754] zfs-import-tpmpool-start[783]: Pool tpmpool in state MISSING, waiting
machine # [   54.382070] I/O error, dev fd0, sector 0 op 0x0:(READ) flags 0x0 phys_seg 1 prio class 2
machine # [   54.383706] floppy: error 10 while reading block 0
machine # [   54.172793] zfs-import-tpmpool-start[783]: Pool tpmpool in state MISSING, waiting
```

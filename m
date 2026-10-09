From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynitrokey: 0.13.0 -> 0.14.0
Date: Fri, 09 Oct 2026 09:56:55 +0000
Message-ID: <568444.r5468549204@nixpkgs.nixlore.dev>
In-Reply-To: <568444@nixpkgs.nixlore.dev>
References: <568444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568444#pullrequestreview-5468549204
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Functions correctly. The new revision information is present.
```console
$ ./results/pynitrokey-x86_64-linux/bin/nitropy nk3 status
Command line tool to interact with Nitrokey devices 0.14.0
UUID:               
Firmware version:   v1.9.1
Init status:        ok
Free blocks (int):  67
Free blocks (ext):  478
Model:              NK3
Variant:            LPC55
Revision:           2
```

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>

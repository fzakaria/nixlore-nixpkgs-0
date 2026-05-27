From: "kalishxern" <kalishxern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scx_full: scx_lavd and scx_bpfland fail to load BPF program on Linux 7.0.10
Date: Wed, 27 May 2026 11:53:30 +0000
Message-ID: <523534.c4554252379@nixpkgs.nixlore.dev>
In-Reply-To: <523534@nixpkgs.nixlore.dev>
References: <523534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523534#issuecomment-4554252379
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updated to the latest unstable which has linux `7.0.10`, both still work fine.

Yeah currently I just solve for myself
```
pkgs-master.linux_7_0.override{argsOverride={version="7.0.9";modDirVersion="7.0.9";src=pkgs.fetchurl{url="mirror://kernel/linux/kernel/v7.x/linux-7.0.9.tar.xz";hash=lib.fakeSha256;};};});
```

Idk if my report are helping or just making people confused, thanks for noticing

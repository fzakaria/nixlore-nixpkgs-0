From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonia: use system zstd and sqlite
Date: Thu, 29 Oct 2026 17:39:29 +0000
Message-ID: <580583.c6503977472@nixpkgs.nixlore.dev>
In-Reply-To: <580583@nixpkgs.nixlore.dev>
References: <580583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580583#issuecomment-6503977472
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this do anything?

```
% ldd /home/joerg/.cache/nixpkgs-review/pr-580583/results/harmonia-x86_64-linux/bin/harmonia
        linux-vdso.so.1 (0x0000701c63d12000)
        libgcc_s.so.1 => /nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib/libgcc_s.so.1 (0x0000701c63c72000)
        libc.so.6 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/libc.so.6 (0x0000701c63a59000)
        /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 => /nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib64/ld-linux-x86-64.so.2 (0x0000701c63d14000)
```

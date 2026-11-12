From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite: package overhaul, modernization
Date: Thu, 12 Nov 2026 14:56:00 +0000
Message-ID: <586838.r5876580143@nixpkgs.nixlore.dev>
In-Reply-To: <586838@nixpkgs.nixlore.dev>
References: <586838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586838#pullrequestreview-5876580143
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

browser fails to open for me
the linked chromium in the wraper does not exist in the path
https://github.com/user-attachments/assets/4babb83f-efa6-4e31-a74e-0a07bcc67c2b
```
[~/.BurpSuite/burpbrowser/156.0.8078.47]$ strings chrome
/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/ld-linux-x86-64.so.2
__libc_start_main
execv
__cxa_finalize
libc.so.6
GLIBC_2.2.5
GLIBC_2.34
/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib:/nix/store/myhwfdgqm39yms5clinafii9i1nmq43h-gcc-16.2.0-lib/lib
_ITM_deregisterTMCloneTable
__gmon_start__
_ITM_registerTMCloneTable
PTE1
u+UH
/nix/store/5iyrnmahv0zkpr5b9gy7ynan71p74isk-chromium-157.0.8103.50/bin/chromium
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:
makeCWrapper '/nix/store/5iyrnmahv0zkpr5b9gy7ynan71p74isk-chromium-157.0.8103.50/bin/chromium'
# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------
```
```bash
ls /nix/store/5iyrnmahv0zkpr5b9gy7ynan71p74isk-chromium-157.0.8103.50/bin/chromium

"/nix/store/5iyrnmahv0zkpr5b9gy7ynan71p74isk-chromium-157.0.8103.50/bin/chromium": No such file or directory (os error 2)
```

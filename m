From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] digilent: init waveforms and adept
Date: Sat, 29 Aug 2026 21:01:10 +0000
Message-ID: <557780.c5464859216@nixpkgs.nixlore.dev>
In-Reply-To: <557780@nixpkgs.nixlore.dev>
References: <557780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557780#issuecomment-5464859216
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557780`
Commit: `244e8c8e16aecce05733288dfee6e6d5cbb3b352`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- digilent-adept
- digilent-waveforms

but in aarch64 these errors:
```
gcc-15.3.0-lib/lib:/nix/store/w7dbq2jaa5r43k751jdfkfnwbas10vr8-gcc-15.3.0-libgcc/lib
  digilent-adept> auto-patchelf: 0 dependencies could not be satisfied
  building '/nix/store/j3w100jh7g9chmxhvscyiwbv7cd4zmkm-digilent-waveforms-3.25.1.drv'...
  digilent-waveforms> Running phase: qtPreHook
  digilent-waveforms> Running phase: unpackPhase
  digilent-waveforms> tar: data.tar.zst: Cannot open: No such file or directory
  digilent-waveforms> tar: Error is not recoverable: exiting now
  error: Cannot build '/nix/store/j3w100jh7g9chmxhvscyiwbv7cd4zmkm-digilent-waveforms-3.25.1.drv'.
         Reason: builder failed with exit code 2.
         Output paths:
           /nix/store/zszl9ys91cr2y4s1xblljjb9025aqn3j-digilent-waveforms-3.25.1
         Last 4 log lines:
         > Running phase: qtPreHook
         > Running phase: unpackPhase
         > tar: data.tar.zst: Cannot open: No such file or directory
         > tar: Error is not recoverable: exiting now
         For full logs, run:
           nix log /nix/store/j3w100jh7g9chmxhvscyiwbv7cd4zmkm-digilent-waveforms-3.25.1.drv
  error: Cannot build '/nix/store/0nj0y5n7vqyyblqpliikj49cr5hbhfmy-digilent-waveforms-3.25.1-fhsenv-rootfs.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/vj4mhwn5rlsndi3yx43xfl9fjqnzm4mb-digilent-waveforms-3.25.1-fhsenv-rootfs
  error: Cannot build '/nix/store/cr0kzfq1jj1pzj2qymp40lb9f0nzwg1s-digilent-waveforms-3.25.1-init.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/fwfcj89zywcalwfi038ma1k805rjm4hl-digilent-waveforms-3.25.1-init
  error: Cannot build '/nix/store/5yb99ry982xnknf1avhx546ckb706ya0-digilent-waveforms-3.25.1-bwrap.drv'.
         Reason: 2 dependencies failed.
         Output paths:
           /nix/store/n9nhfdjyhfzkx54sxa5j3533jrzhvb6r-digilent-waveforms-3.25.1-bwrap
  error: Cannot build '/nix/store/fi3bfks16jxykzp61zzmlrff3m0ikd64-digilent-waveforms-3.25.1.drv'.
         Reason: 2 dependencies failed.
         Output paths:
           /nix/store/fwgimrzvyj3dx22wh98vvxl4jw4yqkyw-digilent-waveforms-3.25.1
  error: Cannot build '/nix/store/w2vd0046bfd66gi65l6vqryvwyq59zgw-review-shell.drv'.
         Reason: 1 dependency failed.
         Output paths:
           /nix/store/f96l589x75cds3s2bm2fs15x8qzxn6pp-review-shell
  1 package failed to build:
  digilent-waveforms
  
  warning: unknown setting 'allowUnfree'
  warning: unknown setting 'allowUnfree'
  warning: unknown setting 'allowUnfree'
  got build log for '/nix/store/myzdd64fbrg53nmpjllwrxbwk74cc54j-digilent-adept-2.30.1.drv^*' from 'daemon'
  error: build log of '/nix/store/fi3bfks16jxykzp61zzmlrff3m0ikd64-digilent-waveforms-3.25.1.drv^*' is not available
```

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abc-verifier: 0.55 -> 0.61
Date: Sat, 31 Jan 2026 11:26:22 +0000
Message-ID: <482629.c3828183868@nixpkgs.nixlore.dev>
In-Reply-To: <482629@nixpkgs.nixlore.dev>
References: <482629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482629#issuecomment-3828183868
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482629`
Commit: `6a42441029b95e4e7b58326dc9af04ad57c80e09`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- acl2

  :white_check_mark: 3 packages built:

- abc-verifier
- librelane
- librelane.dist

---

Error logs: `x86_64-linux`

acl2
<pre>Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/vl/mlib/immdeps.cert (48.555s) at 31-Jan-2026 00:08:14.573
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/projects/x86isa/machine/instructions/push-and-pop.cert (34.993s) at 31-Jan-2026 00:08:14.876
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/vl/lint/condcheck.cert (39.455s) at 31-Jan-2026 00:08:18.081
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/projects/x86isa/machine/instructions/arith-and-logic.cert (38.615s) at 31-Jan-2026 00:08:18.509
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/projects/x86isa/machine/instructions/bit.cert (38.859s) at 31-Jan-2026 00:08:18.739
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/vl/lint/leftright.cert (40.130s) at 31-Jan-2026 00:08:18.763
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/projects/x86isa/machine/instructions/move.cert (41.659s) at 31-Jan-2026 00:08:21.542
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/projects/x86isa/machine/instructions/rotate-and-shift.cert (44.153s) at 31-Jan-2026 00:08:24.032
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/workshops/2023/kumar-etal/nbrs-topics-state.cert (93.078s) at 31-Jan-2026 00:08:27.680
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/projects/filesystems/absfat/abs-find-file.cert (376.433s) at 31-Jan-2026 00:08:30.010
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/vl/transforms/annotate/increment-elim.cert (52.099s) at 31-Jan-2026 00:08:30.731
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/system/fmt-support.cert (638.249s) at 31-Jan-2026 00:08:55.091
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/sv/vl/use-set.cert (94.549s) at 31-Jan-2026 00:09:00.813
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/kestrel/crypto/sha-3/connect-to-keccak-8.cert (164.252s) at 31-Jan-2026 00:09:03.179
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/projects/x86isa/machine/instructions/string.cert (100.335s) at 31-Jan-2026 00:09:20.216
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/kestrel/crypto/sha-3/connect-to-keccak-256.cert (198.623s) at 31-Jan-2026 00:09:37.373
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/projects/filesystems/eqfat.cert (426.619s) at 31-Jan-2026 00:12:09.811
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/workshops/2023/vonhippel-etal/rfc6298.cert (433.793s) at 31-Jan-2026 00:12:19.876
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/projects/async/fifo/round-robin1.cert (733.722s) at 31-Jan-2026 00:13:23.805
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/workshops/2011/krug-et-al/support/MinVisor/setup-nested-page-tables.cert (1059.336s) at 31-Jan-2026 00:18:09.278</pre>

From: "saltrocks" <saltrocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abc-verifier: 0.55 -> 0.61
Date: Sat, 24 Jan 2026 16:14:21 +0000
Message-ID: <482629.c3794944631@nixpkgs.nixlore.dev>
In-Reply-To: <482629@nixpkgs.nixlore.dev>
References: <482629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482629#issuecomment-3794944631
X-GitHub-Login: saltrocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482629`
Commit: `472f8a8ddabc72c383106a15fb8af5a22987a182`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- acl2
- librelane
- librelane.dist

  :white_check_mark: 1 package built:

- abc-verifier

---

Error logs: `x86_64-linux`

acl2
<pre>Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/models/jvm/m6/DJVM/INST/base-loader-preserve-consistent-state.cert (19.030s) at 24-Jan-2026 15:59:47.684
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/vl2014/transforms/annotate/portdecl-sign.cert (11.588s) at 24-Jan-2026 15:59:47.732
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/kestrel/c/atc/symbolic-execution-rules/top.cert (23.292s) at 24-Jan-2026 15:59:47.996
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/vl/mlib/ctxexprs.cert (81.114s) at 24-Jan-2026 15:59:49.001
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/vl2014/lint/duplicate-detect.cert (13.071s) at 24-Jan-2026 15:59:49.959
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/vl2014/mlib/modgen.cert (16.875s) at 24-Jan-2026 15:59:50.468
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/vl2014/mlib/port-tools.cert (16.347s) at 24-Jan-2026 15:59:50.720
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/vl2014/loader/parser/blockitems.cert (16.538s) at 24-Jan-2026 15:59:51.252
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/vl2014/mlib/comment-writer.cert (16.354s) at 24-Jan-2026 15:59:52.141
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/esim/vltoe/wirealist.cert (20.985s) at 24-Jan-2026 15:59:54.345
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/projects/fm9001/proofs.cert (27.094s) at 24-Jan-2026 15:59:57.810
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/fgl/interp.cert (214.326s) at 24-Jan-2026 16:00:07.565
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/workshops/2018/sumners/exloop.cert (37.243s) at 24-Jan-2026 16:00:09.487
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/centaur/gl/gl-generic-interp.cert (36.397s) at 24-Jan-2026 16:00:09.713
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/kestrel/c/atc/function-and-loop-generation.cert (54.547s) at 24-Jan-2026 16:00:19.106
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/system/fmt-support.cert (779.493s) at 24-Jan-2026 16:00:49.649
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/projects/filesystems/hifat-to-lofat-inversion.cert (139.255s) at 24-Jan-2026 16:01:49.771
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/projects/filesystems/absfat/abs-find-file.cert (268.826s) at 24-Jan-2026 16:03:59.125
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/projects/async/fifo/round-robin1.cert (820.821s) at 24-Jan-2026 16:09:51.719
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/workshops/2011/krug-et-al/support/MinVisor/setup-nested-page-tables.cert (1245.837s) at 24-Jan-2026 16:14:15.814</pre>

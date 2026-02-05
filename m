From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abc-verifier: 0.55 -> 0.61
Date: Thu, 05 Feb 2026 04:05:17 +0000
Message-ID: <482629.c3850950921@nixpkgs.nixlore.dev>
In-Reply-To: <482629@nixpkgs.nixlore.dev>
References: <482629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482629#issuecomment-3850950921
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482629 --checkout commit`
Commit: `9726b0059a3dd7c64cad63430ca4c1ecd66a382c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- acl2

  :white_check_mark: 4 packages built:

- abc-verifier
- acl2-minimal
- librelane
- librelane.dist

---

Error logs: `x86_64-linux`

acl2
<pre>Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/kestrel/syntheto/examples/rational-more.cert (20.308s) at 05-Feb-2026 03:39:22.648
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/kestrel/java/atj/deep-code-generation.cert (29.449s) at 05-Feb-2026 03:39:24.984
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/projects/async/gcd/gcd2.cert (13.945s) at 05-Feb-2026 03:39:25.707
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/projects/curve25519/ecp.cert (12.115s) at 05-Feb-2026 03:39:26.778
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/centaur/vl/transforms/unparam/expr-classes.cert (207.806s) at 05-Feb-2026 03:39:27.126
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/projects/async/fifo/round-robin3.cert (20.098s) at 05-Feb-2026 03:39:31.873
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/projects/async/gcd/comp-gcd-cond.cert (18.765s) at 05-Feb-2026 03:39:33.096
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/kestrel/c/syntax/top.cert (38.241s) at 05-Feb-2026 03:39:33.240
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/projects/filesystems/absfat/chain-leading-to-complete.cert (17.626s) at 05-Feb-2026 03:39:35.185
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/kestrel/java/atj/shallow-code-generation.cert (42.700s) at 05-Feb-2026 03:39:38.539
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/projects/filesystems/absfat/abs-alloc.cert (22.140s) at 05-Feb-2026 03:39:38.604
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/intel/assume-to-sva/top.cert (44.126s) at 05-Feb-2026 03:39:40.733
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/kestrel/axe/merge-term-into-dag-array-basic.cert (60.010s) at 05-Feb-2026 03:39:47.862
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/kestrel/c/atc/symbolic-execution-rules/exec-binary-strict-pure.cert (56.223s) at 05-Feb-2026 03:39:51.188
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/kestrel/c/atc/statement-generation.cert (88.271s) at 05-Feb-2026 03:40:22.656
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/centaur/fgl/interp.cert (360.802s) at 05-Feb-2026 03:41:42.320
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/projects/filesystems/hifat-to-lofat-inversion.cert (253.270s) at 05-Feb-2026 03:43:31.283
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/projects/filesystems/absfat/abs-find-file.cert (476.352s) at 05-Feb-2026 03:47:11.873
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/projects/async/fifo/round-robin1.cert (1427.807s) at 05-Feb-2026 03:58:42.863
Built /nix/store/bycxc8afg2xbh7w0rmc88vdfkki3vk55-acl2-8.6/share/acl2/books/workshops/2011/krug-et-al/support/MinVisor/setup-nested-page-tables.cert (2333.269s) at 05-Feb-2026 04:05:15.045</pre>

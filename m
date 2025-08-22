From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.multicore-magic-dscheck:_init;_oc?= =?utf-8?q?amlPackages.saturn:_0.5.0_=E2=86=92_1.0.0?=
Date: Fri, 22 Aug 2025 11:55:27 +0000
Message-ID: <435860.c3214108650@nixpkgs.nixlore.dev>
In-Reply-To: <435860@nixpkgs.nixlore.dev>
References: <435860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435860#issuecomment-3214108650
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are referring to that test failure:
~~~
File "bench/bench_htbl.ml", line 29, characters 21-37:
29 |     let n_ops_todo = Countdown.create ~n_domains () in
                          ^^^^^^^^^^^^^^^^
Error: Unbound module Countdown
~~~

then you may want to update `multicore-bench` to 0.1.7 first:
https://github.com/ocaml-multicore/multicore-bench/blob/0.1.7/CHANGES.md

From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_ocamlPackages.thumper:_init_at_0.1.0;_ocamlPack?= =?utf-8?q?ages.windtrap:_0.1.0_=E2=86=92_0.3.1;_ocamlPackages.ppx=5Fwindt?= =?utf-8?q?rap:_patch;_ocamlPackages.{matrix,mosaic,toffee}:_0.1.0_?= =?utf-8?q?=E2=86=92_0.2.0;_ocamlPackages.k7:_0.9.0_=E2=86=92_0.10.0;_ocam?= =?utf-8?q?lPackages.console:_0.9.0_=E2=86=92_0.10.0?=
Date: Tue, 17 Nov 2026 14:30:46 +0000
Message-ID: <586157.c6950981437@nixpkgs.nixlore.dev>
In-Reply-To: <586157@nixpkgs.nixlore.dev>
References: <586157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586157#issuecomment-6950981437
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build -A ocamlPackages.thumper -A ocamlPackages.windtrap -A ocamlPackages.ppx_windtrap -A ocamlPackages.matrix -A ocamlPackages.mosaic -A ocamlPackages.toffee -A ocamlPackages.k7 -A ocamlPackages.console
/nix/store/q7v89y6xfqj5s0h33w0yp9zvx91sggzd-ocaml5.5.2-thumper-0.1.0
/nix/store/7chjaxv85qx2apw4i2ffis50mmq21fb2-ocaml5.5.2-windtrap-0.3.1
/nix/store/wxf6y8h0l99ki0hkjggj2npk4wpb82l5-ocaml5.5.2-ppx_windtrap-0.3.1
/nix/store/hwij7b2js7il9d82fv1xwq63h7g6zwbq-ocaml5.5.2-matrix-0.2.0
/nix/store/nv8x7dzvfq7v25izas46bhx63mdqlgqa-ocaml5.5.2-mosaic-0.2.0
/nix/store/134aga5h2g8n1ldw0zwhb8cyf9lkmsp9-ocaml5.5.2-toffee-0.2.0
/nix/store/n6x2sa3axdqgmz5x44xn8knj099vqmx6-ocaml5.5.2-k7-0.10.0
/nix/store/jx7m54c2rp2n7s8km08n7klqvxqyb7m0-ocaml5.5.2-console-0.10.0
```

Same builds. Set OCaml version min.

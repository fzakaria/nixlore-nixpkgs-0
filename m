From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.{matrix,mosaic,toffee}:_0.2.0_?= =?utf-8?q?=E2=86=92_0.3.0?=
Date: Thu, 19 Nov 2026 11:38:09 +0000
Message-ID: <590396.c7007995154@nixpkgs.nixlore.dev>
In-Reply-To: <590396@nixpkgs.nixlore.dev>
References: <590396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590396#issuecomment-7007995154
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build --no-out-link -A ocamlPackages.matrix -A ocamlPackages.mosaic -A ocamlPackages.toffee -A ocamlPackages.console -A ocamlPackages.console-eio -A nixtamal
/nix/store/3nkd33cax8zmr3hlfr903b3ya69hvm49-ocaml5.5.2-matrix-0.3.0
/nix/store/6l8ffscws06q5dsg0xrdkv7d6dqi5n1x-ocaml5.5.2-mosaic-0.3.0
/nix/store/r2f763hj1lisdmirjlhpfv4445khfkbk-ocaml5.5.2-toffee-0.3.0
/nix/store/wgk0yq9zpib7i0j3f9hx99xn402ax83w-ocaml5.5.2-console-0.10.0
/nix/store/74z0jq31hr41kkaf8pn75i4kfh9zzq1v-ocaml5.5.2-console-eio-0.10.0
/nix/store/bh27hyj42wqdpl9vqm72ssgyzhzqlx62-ocaml5.5.2-nixtamal-3.1.0-bin
```

It doesn’t seem the breaking changes affect `console`

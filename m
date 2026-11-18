From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPacakages.console{,-eio}:_0.10.0_=E2=86=92?= =?utf-8?q?_0.10.1?=
Date: Wed, 18 Nov 2026 09:52:59 +0000
Message-ID: <589860.c6975030091@nixpkgs.nixlore.dev>
In-Reply-To: <589860@nixpkgs.nixlore.dev>
References: <589860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589860#issuecomment-6975030091
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build --no-out-link -A ocamlPackages.console -A ocamlPackages.console-eio -A nixtamal
/nix/store/b509z5gj8hgvc9vpfjfcvb61br54wsk9-ocaml5.5.2-console-0.10.1
/nix/store/l31zc3chw6xd9m4y00jnvg2k2xn12z3c-ocaml5.5.2-console-eio-0.10.1
/nix/store/kgaibnv2bzv9xy8jxvd0mdw41hjwj80l-ocaml5.5.2-nixtamal-3.1.0-bin
```

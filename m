From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_windtrap: init at 0.1.0; ocamlPackages.{matrix,mosaic,toffee}: init at 0.1.0; ocamlPackages.k7: init at 0.9.0; ocamlPackages.{console,console-eio}: init at 0.9.0
Date: Thu, 05 Nov 2026 17:37:27 +0000
Message-ID: <583240.c6664868359@nixpkgs.nixlore.dev>
In-Reply-To: <583240@nixpkgs.nixlore.dev>
References: <583240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583240#issuecomment-6664868359
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build --no-out-link -A ocamlPackages.ppx_windtrap -A ocamlPackages.matrix -A ocamlPackages.mosaic -A ocamlPackages.toffee -A ocamlPackages.k7 -A ocamlPackages.console -A ocamlPackages.console-eio
/nix/store/phmrbgdsnv5bg1bhs12snk0ci12lbnnl-ocaml5.5.1-ppx_windtrap-0.1.0
/nix/store/cp9b3xjx4gg6w0qk1rqhv204fd7m1nhf-ocaml5.5.1-matrix-0.1.0
/nix/store/anr8sdscbsw0p68whpkvcmzpcqwlh4fl-ocaml5.5.1-mosaic-0.1.0
/nix/store/zirz4fxjh1s1pbhjr95a7jqmav7sk6jc-ocaml5.5.1-toffee-0.1.0
/nix/store/ziq942p0idaqnar8w0jvkymcpzag5p9z-ocaml5.5.1-k7-0.9.0
/nix/store/dpkyvgpk0jaa0f91piivkinbm22vlvzn-ocaml5.5.1-console-0.9.0
/nix/store/bjsqckvb06w8dkmwx2x4ymn91l996nq0-ocaml5.5.1-console-eio-0.9.0
```

No more `dontDetectOcamlConflicts = true`

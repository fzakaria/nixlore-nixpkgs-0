From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] wasmtime: 44.0.1 -> 45.0.0
Date: Thu, 18 Jun 2026 11:23:19 +0000
Message-ID: <532290.c4741442726@nixpkgs.nixlore.dev>
In-Reply-To: <532290@nixpkgs.nixlore.dev>
References: <532290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532290#issuecomment-4741442726
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> odd, nixpkgs-review fails for me, but builds in a local nixpkgs@release-26.05 + merged PR work fine.

Same here, the `nixpkgs-review` fails as per https://github.com/NixOS/nixpkgs/pull/532290#issuecomment-4736137844, but building them right away works:

```
ereslibre in 🌐 hulk in nixpkgs on  pr-532290 took 8s
❯ nix-build -A python313Packages.itkwasm -A python313Packages.itkwasm-downsample -A python313Packages.itkwasm-downsample-emscripten -A python313Packages.itkwasm-downsample-wasi -A python313Packages.itkwasm-image-io -A python313Packages.itkwasm-image-io-emscripten -A python313Packages.itkwasm-image-io-wasi -A python313Packages.wasmtime -A python314Packages.itkwasm -A python314Packages.itkwasm -A python314Packages.itkwasm-downsample-emscripten -A python314Packages.itkwasm-downsample-wasi -A python314Packages.itkwasm-image-io -A python314Packages.itkwasm-image-io-emscripten -A python314Packages.itkwasm-image-io-wasi -A python314Packages.wasmtime -A python313Packages.multiscale-spatial-image -A python313Packages.ngff-zarr -A python314Packages.multiscale-spatial-image -A python314Packages.ngff-zarr -A wasmtime
/nix/store/vyi09nzl49b1ab7lm8kqn6yhc3r4jr78-python3.13-itkwasm-1.0b195
/nix/store/bldqx0bar8lbsj977ywzvmz8ylbkip43-python3.13-itkwasm-downsample-1.8.1
/nix/store/n7rwaq7j4xypi6l9cklsclwd8r5bqr6l-python3.13-itkwasm-downsample-emscripten-1.8.1
/nix/store/biyn5r89nvsg5dpf1qiw8zn0zcfhkbpx-python3.13-itkwasm-downsample-wasi-1.8.1
/nix/store/a3cjf95ws3ndm5qw0gv3lhhcj2s9n1c0-python3.13-itkwasm-image-io-1.6.1
/nix/store/lisdi83gi4015bf394yjik2hkswwkl7c-python3.13-itkwasm-image-io-emscripten-1.6.1
/nix/store/dhd8yd1164fq1s2yx58i6i85dn34nq8r-python3.13-itkwasm-image-io-wasi-1.6.1
/nix/store/bib20gx3f6qs7h1qs404i84gyxd7n9h8-python3.13-wasmtime-45.0.0
/nix/store/gbzv2s4kc467gfg1912rdk335rbmpq9y-python3.14-itkwasm-1.0b195
/nix/store/gbzv2s4kc467gfg1912rdk335rbmpq9y-python3.14-itkwasm-1.0b195
/nix/store/wprjkqm4swhb3rgm8w01kpfdaciyglsc-python3.14-itkwasm-downsample-emscripten-1.8.1
/nix/store/xq82pzzx18brsvp10hcznz5ypg1glbbj-python3.14-itkwasm-downsample-wasi-1.8.1
/nix/store/3ymnzcffvy27msmn7462zfiigj3z4cx7-python3.14-itkwasm-image-io-1.6.1
/nix/store/8rrfmdj55kgc5i6sm16yyidlmd2zxrdr-python3.14-itkwasm-image-io-emscripten-1.6.1
/nix/store/a9kg5rwbq4llqapy47jw63c4s02xhggb-python3.14-itkwasm-image-io-wasi-1.6.1
/nix/store/nig633082z7wvzh1zd4hysbfpgxyd78m-python3.14-wasmtime-45.0.0
/nix/store/w0qp6g5hqyr7kciwkvsq3akanmks6v3w-python3.13-multiscale-spatial-image-2.1.0
/nix/store/2bfa6kkwmh1pipkva9230fwscjzylq51-python3.13-ngff-zarr-0.34.0
/nix/store/345gjmbw0zncpflc9b2xsism3x8diqk0-python3.14-multiscale-spatial-image-2.1.0
/nix/store/jih7jb00cb9qj5b1l60fk7csf53ps6js-python3.14-ngff-zarr-0.34.0
/nix/store/mdlrx9b36g2igaq1yalw9gvamfcwas3m-wasmtime-45.0.0
```

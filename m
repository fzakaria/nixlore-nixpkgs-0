From: "dbuenzli" <dbuenzli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mbedtls:_3.6.4_=E2=86=92_4.0.0?=
Date: Wed, 05 Nov 2025 16:06:38 +0000
Message-ID: <458508.c3492071557@nixpkgs.nixlore.dev>
In-Reply-To: <458508@nixpkgs.nixlore.dev>
References: <458508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458508#issuecomment-3492071557
X-GitHub-Login: dbuenzli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if you want to define a new `tf-psa-crypto` package but just in case note that `tf-psa-crypto` is currently also distributed with `mbedtls` and the latter needs that version of the lib to build the package (see the 'Please note' on [this page](https://github.com/Mbed-TLS/mbedtls/releases))

The mbedtls package will install a new `tfpsacrypto.pc` pkg-config file along side the old `mbedcrypto.pc` files.

As far as compiling and installing the package goes, also not a `cmake` expert but [here's](https://github.com/dbuenzli/distrib-crutch.opam/blob/d59fff18820912879962ccd7eb9689f918f5b4a1/packages/libmbedtls-dev/libmbedtls-dev.4.0.0/opam#L16-L41) what I came up with.

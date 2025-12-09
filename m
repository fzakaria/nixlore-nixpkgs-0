From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.34.5 -> 1.34.6
Date: Tue, 09 Dec 2025 18:42:39 +0000
Message-ID: <469148.c3633728647@nixpkgs.nixlore.dev>
In-Reply-To: <469148@nixpkgs.nixlore.dev>
References: <469148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469148#issuecomment-3633728647
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's building on aarch64-darwin (rebased on top of nixpkgs-unstable)

```console
$ nix-build -A pkgs.c-ares.passthru.tests -j12; echo $?
/nix/store/xpagkwfidccai2rja0g6d56rgp36835a-curl-8.17.0-bin
/nix/store/hikcy4hh54q9bhhh3rjfs3ycd5z4679g-grpc-1.76.0
0
```

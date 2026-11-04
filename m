From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.12.1 -> 2.12.2
Date: Wed, 04 Nov 2026 09:12:56 +0000
Message-ID: <578946.c6627117512@nixpkgs.nixlore.dev>
In-Reply-To: <578946@nixpkgs.nixlore.dev>
References: <578946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578946#issuecomment-6627117512
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The strange hash mismatch issues on the archive.org dashboard download URL are back for me with this version (on `x86_64-linux`):

```
error: hash mismatch in fixed-output derivation '/nix/store/yaf0a61w1x7a209m4njv2nhylll17wvv-source.drv':
         specified: sha256-SKPGpQLRo1CkwKyh5O1/jB7EsGzVqh7qxy4uuLrehJI=
            got:    sha256-Dv/xc2FrviddlV3FxAvBCVmaqWU8MsRQjf3qGpLRfW8=
```

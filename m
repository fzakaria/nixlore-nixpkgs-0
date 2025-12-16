From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphone: fix sdk hash
Date: Tue, 16 Dec 2025 15:12:55 +0000
Message-ID: <470785.c3661053789@nixpkgs.nixlore.dev>
In-Reply-To: <470785@nixpkgs.nixlore.dev>
References: <470785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470785#issuecomment-3661053789
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this I am now getting:

```
┃ error: hash mismatch in fixed-output derivation '/nix/store/ag4mf8sdr95cx7vj731ykz5ziv7phfr4-source.drv':
┃          specified: sha256-YG+GF6En1r8AYoIj7E5hqPcmXidMmO0ZKVx/YC5w55I=
┃             got:    sha256-iZqKCRSpuUWOaNGma6+8Ab7fdU0fwrrlng9VapCBBxQ=
```

I think we need a new strategy.

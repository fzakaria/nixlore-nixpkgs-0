From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] linphone: fix sdk hash
Date: Tue, 16 Dec 2025 14:56:45 +0000
Message-ID: <471087.c3660973728@nixpkgs.nixlore.dev>
In-Reply-To: <471087@nixpkgs.nixlore.dev>
References: <471087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471087#issuecomment-3660973728
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried again and managed to fetch but got:

```
error: hash mismatch in fixed-output derivation '/nix/store/y3yjvrac2pfnwp8bbayfd13cb2h6lp75-source.drv':
         specified: sha256-YG+GF6En1r8AYoIj7E5hqPcmXidMmO0ZKVx/YC5w55I=
            got:    sha256-n8s0+I/SzcLswKzYzjcJB/fSsfmUKVSP8wlrEpgzmEs=
```

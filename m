From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 11.1.0 -> 11.2.1
Date: Fri, 03 Apr 2026 17:40:41 +0000
Message-ID: <506238.c4184442037@nixpkgs.nixlore.dev>
In-Reply-To: <506238@nixpkgs.nixlore.dev>
References: <506238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506238#issuecomment-4184442037
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The passthru tests don't run cleanly for me, on x86_64-linux

```
# nix-build -A limine.passthru.tests
building '/nix/store/l8fxs445if8fns6b80q0qymqx0jv4zc4-Python-3.13.12.tar.xz.drv'...
error: hash mismatch in fixed-output derivation '/nix/store/l8fxs445if8fns6b80q0qymqx0jv4zc4-Python-3.13.12.tar.xz.drv':
         specified: sha256-rygs1TSjNE/fGJrHxuSHo9y9fKI+3eSj0BLFrpnFTBg=
            got:    sha256-KoTNMd2Njqiq/3XeZvwbSwEn3VeZqlCmSumjE4hbRZM=
```

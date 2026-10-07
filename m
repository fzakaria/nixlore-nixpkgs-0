From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixing-station: 3.1.3 -> 3.2.0
Date: Wed, 07 Oct 2026 01:28:50 +0000
Message-ID: <568443.r5436556700@nixpkgs.nixlore.dev>
In-Reply-To: <568443@nixpkgs.nixlore.dev>
References: <568443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568443#pullrequestreview-5436556700
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

PR unusable as is due to FOD hash mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/3v5nm2dkb5bbkqmzds0mgc9p9va8l32k-mixing-station-3.2.0.zip.drv':
           likely URL: (unknown)
            specified: sha256-RJoAesvJeU2YZxfTUypW6TaOO9qEYYZLBNgx3gU77us=
                  got: sha256-Du6eZDNThMD8L8oUQLkUpfKoK+PM0nDKcQ2LUxR9BU4=
        expected path: /nix/store/dj6af139aaxl0a6pha03kq6k83mhccz9-mixing-station-3.2.0.zip
             got path: /nix/store/bbs1h37dmd1vvq6c6fs3v879cmj8rqsx-mixing-station-3.2.0.zip
```
I suspect upstream messed around with the released tarball for some reason.

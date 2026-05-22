From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: 9.2.18_3 -> 9.4.14_1
Date: Fri, 22 May 2026 11:47:11 +0000
Message-ID: <512638.c4518371118@nixpkgs.nixlore.dev>
In-Reply-To: <512638@nixpkgs.nixlore.dev>
References: <512638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512638#issuecomment-4518371118
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odly enough this does not work for me with:

```
 error: hash mismatch in fixed-output derivation '/nix/store/h7qbkiydxd67scaapgwwpnj109jjycl0-nomachine_9.4.14_1_x86_64.tar.gz.drv':
          specified: sha256-tLL8l/UgTiVzGs+mwJeRUlVA8lH72JVogBOEpaSr2AY=
             got:    sha256-CJjm8piRZ0xSmiiRMjwl7UZIAlCd+Oh9Lw1RBYWo4Jc=
```

so maybe they changed the file? Which would be weird

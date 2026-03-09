From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nchat:_5.12.21_=E2=86=92_5.13.17?=
Date: Mon, 09 Mar 2026 13:39:22 +0000
Message-ID: <498193.c4023866362@nixpkgs.nixlore.dev>
In-Reply-To: <498193@nixpkgs.nixlore.dev>
References: <498193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498193#issuecomment-4023866362
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build fails on:
```
In file included from /nix/var/nix/builds/nix-87043-307588413/source/lib/tgchat/src/tgchat.cpp:20:
/nix/var/nix/builds/nix-87043-307588413/source/lib/tgchat/ext/td/td/telegram/Client.h:11:10: fatal error: 'td/telegram/td_api.h' file not found
   11 | #include "td/telegram/td_api.h"
      |          ^~~~~~~~~~~~~~~~~~~~~~
1 error generated.
```

Root cause is:
```
-- Could NOT find OpenSSL, try to set the path to OpenSSL root folder in the system variable OPENSSL_ROOT_DIR (missing: OPENSSL_CRYPTO_LIBRARY OPENSSL_INCLUDE_DIR)
```

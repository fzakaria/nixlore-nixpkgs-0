From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] uctodata: 0.4 -> 0.11
Date: Wed, 08 Oct 2025 19:45:00 +0000
Message-ID: <450024.c3382987965@nixpkgs.nixlore.dev>
In-Reply-To: <450024@nixpkgs.nixlore.dev>
References: <450024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450024#issuecomment-3382987965
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `timblserver` now has a dependency on `icu`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450024`
Commit: `cb3a255335f527b411a28c476fc6ade7716c37b4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- timblserver

  :white_check_mark: 8 packages built:

- frog
- frogdata
- libfolia
- mbt
- ticcutils
- timbl
- ucto
- uctodata

---

Error logs: `x86_64-linux`

timblserver
<pre>checking for memmove... yes
checking for library containing gethostbyname... none required
checking for library containing socket... none required
checking for socklen_t... yes
checking pkg-config is at least version 0.9.0... yes
checking for ticcutils &gt;= 0.36 ... yes
checking for libxml-2.0 &gt;= 2.6.16 ... yes
checking for timbl &gt;= 6.8 ... yes
checking for icu-uc &gt;= 50 icu-io ... no
configure: error: Package requirements (icu-uc &gt;= 50 icu-io ) were not met:

No package &#x27;icu-uc&#x27; found
No package &#x27;icu-io&#x27; found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables ICU_CFLAGS
and ICU_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.</pre>

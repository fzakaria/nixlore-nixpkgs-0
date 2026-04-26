From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] firebird_3: 3.0.13 -> 3.0.14; firebird_4: 4.0.6 -> 4.0.7; firebird_5: init at 5.0.4
Date: Sun, 26 Apr 2026 09:51:54 +0000
Message-ID: <513638.c4321761166@nixpkgs.nixlore.dev>
In-Reply-To: <513638@nixpkgs.nixlore.dev>
References: <513638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513638#issuecomment-4321761166
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513638`
Commit: `acc3aeea92475c144dc98b52a8398eb537aea9c5`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- fileshelter
- firebird (firebird_5)
- firebird_3
- firebird_4
- flamerobin
- lms
- wt

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

firebird_3
<pre>can&#x27;t format message 17:3 -- message file /build/source/gen/Release/firebird/firebird.msg not found
gpre version LI-V3.0.14.33856 Firebird 3.0
g++ -I/build/source/src/include/gen -I/build/source/src/include  -ggdb -DFB_SEND_FLAGS=MSG_NOSIGNAL -DLINUX -DAMD64 -pipe -MMD -fPIC -fmessage-length=0 -fno-delete-null-pointer-checks -O3 -fno-omit-frame-pointer  -fno-rtti -DU_SHOW_CPLUSPLUS_API=0 -DU_SHOW_CPLUSPLUS_HEADER_API=0 -std=gnu++03  -c /build/source/temp/Release/gpre/std/gpre_meta.cpp -o /build/source/temp/Release/gpre/std/gpre_meta.o
can&#x27;t format message 17:0 -- message file /build/source/gen/Release/firebird/firebird.msg not found
Could not find acceptable ICU library
can&#x27;t format message 17:0 -- message file /build/source/gen/Release/firebird/firebird.msg not found
can&#x27;t format message 17:120 -- message file /build/source/gen/Release/firebird/firebird.msg not foundcan&#x27;t format message 17:0 -- message file /build/source/gen/Release/firebird/firebird.msg not found
Could not find acceptable ICU library

Could not find acceptable ICU library
make[3]: *** [Makefile:367: metadata.fdb] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: *** [Makefile:387: msg.timestamp] Error 1
make[3]: *** [Makefile:378: security.fdb] Error 1
make[3]: Leaving directory &#x27;/build/source/gen&#x27;
make[2]: *** [Makefile:197: master_process] Error 2
make[2]: Leaving directory &#x27;/build/source/gen&#x27;
make[1]: *** [Makefile:66: firebird] Error 2
make[1]: Leaving directory &#x27;/build/source/gen&#x27;
make: *** [Makefile:6: firebird] Error 2</pre>

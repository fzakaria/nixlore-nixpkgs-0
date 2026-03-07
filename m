From: "half-duplex" <half-duplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: Build failure: telegram-desktop (zip.h: No such file or directory)
Date: Sat, 07 Mar 2026 22:07:51 +0000
Message-ID: <497549.c4017498750@nixpkgs.nixlore.dev>
In-Reply-To: <497549@nixpkgs.nixlore.dev>
References: <497549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497549#issuecomment-4017498750
X-GitHub-Login: half-duplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On [hydra](https://hydra.nixos.org/build/323262531) (and in op's screenshot) the failure is
```
FAILED: [code=1] Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/spellchecker_common.cpp.o 
[...]
In file included from /build/source/Telegram/SourceFiles/chat_helpers/spellchecker_common.cpp:13:
/build/source/Telegram/lib_base/base/zlib_help.h:9:10: fatal error: zip.h: No such file or directory
    9 | #include <zip.h>
      |          ^~~~~~~
compilation terminated.
[1027/1657] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/chat_helpers/message_field.cpp.o
ninja: build stopped: subcommand failed.
```

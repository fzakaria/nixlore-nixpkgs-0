From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.webengine: fix build on aarch64-darwin
Date: Sat, 16 May 2026 15:52:17 +0000
Message-ID: <520332.c4467327742@nixpkgs.nixlore.dev>
In-Reply-To: <520332@nixpkgs.nixlore.dev>
References: <520332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520332#issuecomment-4467327742
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now fails on
```
xceptions -Wobjc-property-assign-on-object-type -fvisibility-inlines-hidden -include obj/net/net/precompile.h-mm -c gen/net/net_jumbo_mm.mm -o obj/net/net/net_jumbo_mm.o
       > In file included from gen/net/net_jumbo_mm.mm:7:
       > ./../../../../../src/3rdparty/chromium/net/base/network_change_notifier_apple.mm:8:10: fatal error: 'resolv.h' file not found
       >     8 | #include <resolv.h>
       >       |          ^~~~~~~~~~
       > 1 error generated.
       > [7026/23403] CXX obj/net/net/net_jumbo_68.o
       > ninja: build stopped: subcommand failed.
```

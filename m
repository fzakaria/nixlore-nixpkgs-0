From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.git: 2.31pre20250712_b1245123 -> 2.32pre20250919_07b96c1d
Date: Thu, 18 Sep 2025 20:29:25 +0000
Message-ID: <444089.c3309597282@nixpkgs.nixlore.dev>
In-Reply-To: <444089@nixpkgs.nixlore.dev>
References: <444089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444089#issuecomment-3309597282
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, our SONAME changes from https://github.com/NixOS/nix/pull/13995 are slightly broken for unstable versions.

```
       > clang++  -o libnixutil.2.3220250918_3a687eeb.dylib libnixutil.2.3220250918_3a687eeb.dylib.p/archive.cc.o libnixutil.2.3220250918_3a687eeb.dylib.p/args.cc.o libnixutil.2.3220250918_3a687eeb.dylib.p/base-n.cc.o libnixutil.2.3220250918_3a687eeb.d
       > ld: malformed 32-bit x.y.z version number: 2.3220250918_3a687eeb
       > clang++: error: linker command failed with exit code 1 (use -v to see invocation)
       > ninja: build stopped: subcommand failed.
```

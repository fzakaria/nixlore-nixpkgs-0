From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuck: 1.4.2.0 -> 1.5.5.6, refactor, move to pkgs/by-name
Date: Tue, 20 Jan 2026 21:07:12 +0000
Message-ID: <464301.c3774952333@nixpkgs.nixlore.dev>
In-Reply-To: <464301@nixpkgs.nixlore.dev>
References: <464301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464301#issuecomment-3774952333
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464301`
Commit: `e47b774046ef5d4d82764cf8ecf15b792e5766c2`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- chuck

---

Error logs: `aarch64-darwin`

chuck
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3/bin/bash -C src DESTDIR=\$\(out\)/bin mac
make: Entering directory &#x27;/nix/var/nix/builds/nix-build-chuck-1.5.5.6.drv-0/b/source/src&#x27;
-------------
[chuck-core]: compiling...
make mac -C core  CXXFLAGS=&quot;&quot;
make[1]: Entering directory &#x27;/nix/var/nix/builds/nix-build-chuck-1.5.5.6.drv-0/b/source/src/core&#x27;
bison -dv -b chuck chuck.y
warning: unhandled Platform key FamilyDisplayName
warning: unhandled Platform key FamilyDisplayName
gcc -I. -Ilo -O3 -D__MACOSX_CORE__  -isysroot /nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk  -c chuck.tab.c -o chuck.tab.o
/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3/bin/bash: line 1: gcc: command not found
make[1]: *** [makefile:161: chuck.tab.o] Error 127
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-build-chuck-1.5.5.6.drv-0/b/source/src/core&#x27;
make: *** [makefile:266: chuck-core] Error 2
make: Leaving directory &#x27;/nix/var/nix/builds/nix-build-chuck-1.5.5.6.drv-0/b/source/src&#x27;</pre>

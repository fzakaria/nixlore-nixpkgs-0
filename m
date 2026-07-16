From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: Fix building with Lua
Date: Thu, 16 Jul 2026 07:02:24 +0000
Message-ID: <539913.c4989104782@nixpkgs.nixlore.dev>
In-Reply-To: <539913@nixpkgs.nixlore.dev>
References: <539913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539913#issuecomment-4989104782
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539913`
Commit: `46911f50942dac5efbd0b3c9e8d0c96e60646888`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- dovecot_pigeonhole

  :white_check_mark: 10 packages built:

- dovecot
- dovecot-fts-flatcurve
- dovecot_2_3
- dovecot_pigeonhole_0_5
- lua51Packages.json
- lua52Packages.json
- lua53Packages.json
- lua54Packages.json
- lua55Packages.json
- luajitPackages.json

---

dovecot_pigeonhole
<pre>  CC       test-rfc2822.o
  CC       test-urn.o
  CCLD     libsieve_util.la
  CCLD     test-edit-mail
  CCLD     test-rfc2822
ld: library not found for -licui18n
ld: library not found for -licui18n
clangclang: : error: linker command failed with exit code 1 (use -v to see invocation)
error: linker command failed with exit code 1 (use -v to see invocation)
make[4]: *** [Makefile:547: test-edit-mail] Error 1
make[4]: *** Waiting for unfinished jobs....
make[4]: *** [Makefile:551: test-rfc2822] Error 1
make[4]: Leaving directory &#x27;/nix/var/nix/builds/nix-5803-132524093/source/src/lib-sieve/util&#x27;
make[3]: *** [Makefile:949: all-recursive] Error 1
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-5803-132524093/source/src/lib-sieve&#x27;
make[2]: *** [Makefile:473: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-5803-132524093/source/src&#x27;
make[1]: *** [Makefile:819: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-5803-132524093/source&#x27;
make: *** [Makefile:676: all] Error 2</pre>

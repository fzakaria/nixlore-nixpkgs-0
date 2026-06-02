From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scalene: 2.2.1 -> 2.3.0
Date: Tue, 02 Jun 2026 16:15:17 +0000
Message-ID: <526865.c4604378596@nixpkgs.nixlore.dev>
In-Reply-To: <526865@nixpkgs.nixlore.dev>
References: <526865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526865#issuecomment-4604378596
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526865`
Commit: `52c15f3e5bdf860fa208cc4565473fb3f9ab121b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- scalene (python313Packages.scalene)
- python314Packages.scalene

---

scalene
<pre>        License :: OSI Approved :: Apache Software License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
make vendor-deps
mkdir -p vendor
cd vendor &amp;&amp; curl -fsSL https://github.com/libunwind/libunwind/releases/download/v1.8.1/libunwind-1.8.1.tar.gz | tar xz
sh: line 1: curl: command not found

gzip: stdin: unexpected end of file
tar: Child returned status 1
tar: Error is not recoverable: exiting now
make: *** [GNUmakefile:81: vendor/libunwind/configure] Error 2
error: command &#x27;/nix/store/vlq7nnw39j7rwk0pp68w1fcwzpxahm9h-gnumake-4.4.1/bin/make&#x27; failed with exit code 2

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unixtools.more: fix accessing version on darwin
Date: Wed, 03 Dec 2025 01:56:47 +0000
Message-ID: <461422.c3604700049@nixpkgs.nixlore.dev>
In-Reply-To: <461422@nixpkgs.nixlore.dev>
References: <461422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461422#issuecomment-3604700049
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461422`
Commit: [`498edffe99571de2bd3f7ecbf5692bdf67868f27`](https://github.com/NixOS/nixpkgs/commit/498edffe99571de2bd3f7ecbf5692bdf67868f27) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/498edffe99571de2bd3f7ecbf5692bdf67868f27..pull/461422/head))
Merge: [`cd6bfcc41bce5d800aeb72ada7ee5c3febe77f8b`](https://github.com/NixOS/nixpkgs/commit/cd6bfcc41bce5d800aeb72ada7ee5c3febe77f8b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19879062407

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 31 packages built:

- gawk-with-extensions
- gawkextlib.abort
- gawkextlib.aregex
- gawkextlib.csv
- gawkextlib.errno
- gawkextlib.gawkextlib
- gawkextlib.gd
- gawkextlib.haru
- gawkextlib.json
- gawkextlib.lmdb
- gawkextlib.mbs
- gawkextlib.mpfr
- gawkextlib.nl_langinfo
- gawkextlib.pgsql
- gawkextlib.redis
- gawkextlib.select
- gawkextlib.timex
- gawkextlib.xml
- jira-cli-go
- more (unixtools.more)
- perl538Packages.AppSqitch
- perl538Packages.AppSqitch.devdoc
- perl538Packages.IOPager
- perl538Packages.IOPager.devdoc
- perlPackages.AppSqitch (perl540Packages.AppSqitch)
- perlPackages.AppSqitch.devdoc (perl540Packages.AppSqitch.devdoc)
- perlPackages.IOPager (perl540Packages.IOPager)
- perlPackages.IOPager.devdoc (perl540Packages.IOPager.devdoc)
- sqitchMysql
- sqitchPg
- sqitchSqlite

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- gawk-with-extensions
- gawkextlib.select

  :white_check_mark: 29 packages built:

- gawkextlib.abort
- gawkextlib.aregex
- gawkextlib.csv
- gawkextlib.errno
- gawkextlib.gawkextlib
- gawkextlib.gd
- gawkextlib.haru
- gawkextlib.json
- gawkextlib.lmdb
- gawkextlib.mbs
- gawkextlib.mpfr
- gawkextlib.nl_langinfo
- gawkextlib.pgsql
- gawkextlib.redis
- gawkextlib.timex
- gawkextlib.xml
- jira-cli-go
- more (unixtools.more)
- perl538Packages.AppSqitch
- perl538Packages.AppSqitch.devdoc
- perl538Packages.IOPager
- perl538Packages.IOPager.devdoc
- perlPackages.AppSqitch (perl540Packages.AppSqitch)
- perlPackages.AppSqitch.devdoc (perl540Packages.AppSqitch.devdoc)
- perlPackages.IOPager (perl540Packages.IOPager)
- perlPackages.IOPager.devdoc (perl540Packages.IOPager.devdoc)
- sqitchMysql
- sqitchPg
- sqitchSqlite

---

Error logs: `aarch64-darwin`

gawkextlib.select
<pre>	fi ; \
	fi ; \
done
============== _nonblock =============
*** nonblock.ok	Thu Jan  1 00:00:01 1970
--- _nonblock	Wed Dec  3 01:30:26 2025
***************
*** 9,14 ****
  hello
  1 would block; pausing...
  2 would block; pausing...
- 3 would block; pausing...
  goodbye
  0
--- 9,13 ----
make[2]: *** [Makefile:530: diffout] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-6185-2306245882/code-f6c75b4/select/test&#x27;
make[1]: *** [Makefile:561: check] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-6185-2306245882/code-f6c75b4/select/test&#x27;
make: *** [Makefile:589: check-recursive] Error 1</pre>

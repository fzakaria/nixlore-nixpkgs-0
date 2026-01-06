From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsverity-utils: 1.6 -> 1.7
Date: Tue, 06 Jan 2026 14:19:07 +0000
Message-ID: <474224.c3714876627@nixpkgs.nixlore.dev>
In-Reply-To: <474224@nixpkgs.nixlore.dev>
References: <474224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474224#issuecomment-3714876627
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474224`
Commit: [`00f74b01296b6369b48120cbc6928ce85b2d4f62`](https://github.com/NixOS/nixpkgs/commit/00f74b01296b6369b48120cbc6928ce85b2d4f62) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00f74b01296b6369b48120cbc6928ce85b2d4f62..pull/474224/head))
Merge: [`8b7b052d902f703243194ef46cd565c6ac563091`](https://github.com/NixOS/nixpkgs/commit/8b7b052d902f703243194ef46cd565c6ac563091)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/20750707252

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- bootc
- composefs
- composefs.dev
- composefs.lib
- ostree-full
- ostree-full.dev
- ostree-full.installedTests
- ostree-full.man
- rauc

  :white_check_mark: 3 packages built:

- fsverity-utils
- fsverity-utils.dev
- fsverity-utils.lib

---

Error logs: `x86_64-linux`

composefs
<pre>[6/6] 🌗 check-random-fuse                    47s
[6/6] 🌘 check-random-fuse                    48s
[6/6] 🌑 check-random-fuse                    49s
[6/6] 🌒 check-random-fuse                    50s
[6/6] 🌓 check-random-fuse                    51s
[6/6] 🌔 check-random-fuse                    52s
[6/6] 🌕 check-random-fuse                    53s
[6/6] 🌖 check-random-fuse                    54s
[6/6] 🌗 check-random-fuse                    55s
[6/6] 🌘 check-random-fuse                    56s
6/6 check-random-fuse          OK             56.81s

Summary of Failures:

3/6 check-units         FAIL            0.37s   exit status 1

Ok:                5
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- bootc
- composefs
- composefs.dev
- composefs.lib
- ostree-full
- ostree-full.dev
- ostree-full.installedTests
- ostree-full.man
- rauc

  :white_check_mark: 3 packages built:

- fsverity-utils
- fsverity-utils.dev
- fsverity-utils.lib

---

Error logs: `aarch64-linux`

composefs
<pre>[6/6] 🌕 check-random-fuse                    29s
[6/6] 🌖 check-random-fuse                    30s
[6/6] 🌗 check-random-fuse                    31s
[6/6] 🌘 check-random-fuse                    32s
[6/6] 🌑 check-random-fuse                    33s
[6/6] 🌒 check-random-fuse                    34s
[6/6] 🌓 check-random-fuse                    35s
[6/6] 🌔 check-random-fuse                    36s
[6/6] 🌕 check-random-fuse                    37s
[6/6] 🌖 check-random-fuse                    38s
6/6 check-random-fuse          OK             38.98s

Summary of Failures:

2/6 check-units         FAIL            0.15s   exit status 1

Ok:                5
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*

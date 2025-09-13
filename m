From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: 1.12.12 -> 1.12.13
Date: Sat, 13 Sep 2025 13:31:33 +0000
Message-ID: <442615.c3288363635@nixpkgs.nixlore.dev>
In-Reply-To: <442615@nixpkgs.nixlore.dev>
References: <442615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442615#issuecomment-3288363635
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442615`
Commit: [`8a97385f6e5c977b7a84e97b20f571fdb249bf80`](https://github.com/NixOS/nixpkgs/commit/8a97385f6e5c977b7a84e97b20f571fdb249bf80) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a97385f6e5c977b7a84e97b20f571fdb249bf80..pull/442615/head))
Merge: [`1512b10c90a0caf78a1163fdb51dc3fac2d013c2`](https://github.com/NixOS/nixpkgs/commit/1512b10c90a0caf78a1163fdb51dc3fac2d013c2)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/17697016150

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- lbdb
- mu
- mu.mu4e

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- lbdb
- mu
- mu.mu4e

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- lbdb
- mu
- mu.mu4e

---

Error logs: `x86_64-darwin`

mu
<pre>[47/47] 🌕 test-cmd-move                           87s
[47/47] 🌖 test-cmd-move                           88s
[47/47] 🌗 test-cmd-move                           89s
[47/47] 🌘 test-cmd-move                           90s
[47/47] 🌑 test-cmd-move                           91s
[47/47] 🌒 test-cmd-move                           92s
[47/47] 🌓 test-cmd-move                           93s
[47/47] 🌔 test-cmd-move                           94s
[47/47] 🌕 test-cmd-move                           95s
[47/47] 🌖 test-cmd-move                           96s
47/47 test-cmd-move                 OK             96.66s

Summary of Failures:

35/47 test-store            FAIL           79.92s   killed by signal 6 SIGABRT

Ok:                46
Fail:              1

Full log written to /nix/build/nix-build-mu-1.12.13.drv-73738-2690511469/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- lbdb
- mu
- mu.mu4e

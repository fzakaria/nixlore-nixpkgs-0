From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cld2: fix for CMake 4
Date: Tue, 07 Oct 2025 09:30:47 +0000
Message-ID: <449403.c3375991279@nixpkgs.nixlore.dev>
In-Reply-To: <449403@nixpkgs.nixlore.dev>
References: <449403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449403#issuecomment-3375991279
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449403`
Commit: [`5238a8ac8ea3f9b135b8dca9955f6e9a5e7038be`](https://github.com/NixOS/nixpkgs/commit/5238a8ac8ea3f9b135b8dca9955f6e9a5e7038be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5238a8ac8ea3f9b135b8dca9955f6e9a5e7038be..pull/449403/head))
Merge: [`1b9fa2d0927f28ace119a43b435a66e757646c88`](https://github.com/NixOS/nixpkgs/commit/1b9fa2d0927f28ace119a43b435a66e757646c88)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18307618142

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- cld2
- lbdb
- mu
- mu.mu4e

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- cld2
- lbdb
- mu
- mu.mu4e

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- lbdb
- mu
- mu.mu4e

  :white_check_mark: 1 package built:

- cld2

---

Error logs: `x86_64-darwin`

mu
<pre>[47/47] 🌒 test-cmd-move                           92s
[47/47] 🌓 test-cmd-move                           93s
[47/47] 🌔 test-cmd-move                           94s
[47/47] 🌕 test-cmd-move                           95s
[47/47] 🌖 test-cmd-move                           96s
[47/47] 🌗 test-cmd-move                           97s
[47/47] 🌘 test-cmd-move                           98s
[47/47] 🌑 test-cmd-move                           99s
[47/47] 🌒 test-cmd-move                           100s
[47/47] 🌓 test-cmd-move                           101s
47/47 test-cmd-move                 OK             101.95s

Summary of Failures:

35/47 test-store            FAIL           84.25s   killed by signal 6 SIGABRT

Ok:                46
Fail:              1

Full log written to /nix/build/nix-10754-2039617041/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- cld2
- lbdb
- mu
- mu.mu4e

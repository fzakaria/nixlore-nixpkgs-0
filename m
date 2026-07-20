From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenroom: enable tests
Date: Mon, 20 Jul 2026 18:10:23 +0000
Message-ID: <543911.c5025581074@nixpkgs.nixlore.dev>
In-Reply-To: <543911@nixpkgs.nixlore.dev>
References: <543911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543911#issuecomment-5025581074
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#543911](https://github.com/NixOS/nixpkgs/pull/543911)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 543911`
Commit: [`cbaf3a67591e7b4bb51727a1aa2a164abcef55e4`](https://github.com/NixOS/nixpkgs/commit/cbaf3a67591e7b4bb51727a1aa2a164abcef55e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbaf3a67591e7b4bb51727a1aa2a164abcef55e4..pull/543911/head))
Merge: [`95f1d186f8ee784c81bcfabc79140ba93a81669c`](https://github.com/NixOS/nixpkgs/commit/95f1d186f8ee784c81bcfabc79140ba93a81669c)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/29762624732

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zenroom

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zenroom

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- zenroom

---

Error logs: `aarch64-darwin`

zenroom
<pre>[76/76] 🌘 zenroom:zencode_zkp_multi_petitions                            3/300s
[76/76] 🌑 zenroom:zencode_zkp_multi_petitions                            4/300s
[76/76] 🌒 zenroom:zencode_zkp_multi_petitions                            5/300s
[76/76] 🌓 zenroom:zencode_zkp_multi_petitions                            6/300s
[76/76] 🌔 zenroom:zencode_zkp_multi_petitions                            7/300s
[76/76] 🌕 zenroom:zencode_zkp_multi_petitions                            8/300s
76/76 zenroom:zencode_zkp_multi_petitions                OK               8.69s

Summary of Failures:

25/76 zenroom:zencode_cookbook_ecdh_encrypt_json FAIL             0.79s   exit status 1

Ok:                75
Fail:              1

Full log written to /nix/build/nix-4266-3089094586/source/meson/meson-logs/testlog.txt
FAILED: [code=1] meson-internal__test
/nix/store/l3lbknbvy2d9p3pcdw14b724dhksj8cc-meson-1.10.2/bin/meson test --no-rebuild --print-errorlogs
ninja: build stopped: subcommand failed.
make: *** [Makefile:104: check-osx] Error 1</pre>

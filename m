From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.botan-low: Enable testcases again
Date: Sun, 21 Dec 2025 15:24:28 +0000
Message-ID: <472498.c3678895167@nixpkgs.nixlore.dev>
In-Reply-To: <472498@nixpkgs.nixlore.dev>
References: <472498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472498#issuecomment-3678895167
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472498`
Commit: [`fc860932f6a26a496cdeca4f26a70426bc29a2ba`](https://github.com/NixOS/nixpkgs/commit/fc860932f6a26a496cdeca4f26a70426bc29a2ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc860932f6a26a496cdeca4f26a70426bc29a2ba..pull/472498/head))
Merge: [`e6ca717089adaa71635fdfe759b72e1c92d5442d`](https://github.com/NixOS/nixpkgs/commit/e6ca717089adaa71635fdfe759b72e1c92d5442d)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20411711973

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- haskellPackages.botan-low
- haskellPackages.botan-low.doc

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- haskellPackages.botan-low
- haskellPackages.botan-low.doc

---

Error logs: `aarch64-linux`

haskellPackages.botan-low
<pre>  totpInit [✔]
  totpGenerate [✔]
  totpCheck [✔]

Finished in 0.0004 seconds
9 examples, 0 failures
Test suite botan-low-totp-tests: PASS
Test suite logged to: dist/test/botan-low-0.0.2.0-botan-low-totp-tests.log
Test suite botan-low-zfec-tests: RUNNING...

zfecEncode
  encodes a message into shares [✔]
zfecDecode
  recovers a message from enough shares [✔]

Finished in 0.0002 seconds
2 examples, 0 failures
Test suite botan-low-zfec-tests: PASS
Test suite logged to: dist/test/botan-low-0.0.2.0-botan-low-zfec-tests.log
26 of 27 test suites (26 of 27 test cases) passed.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- haskellPackages.botan-low
- haskellPackages.botan-low.doc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- haskellPackages.botan-low
- haskellPackages.botan-low.doc

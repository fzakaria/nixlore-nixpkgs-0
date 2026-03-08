From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: re-add gst-plugins-good input
Date: Sun, 08 Mar 2026 11:57:29 +0000
Message-ID: <497869.c4018917961@nixpkgs.nixlore.dev>
In-Reply-To: <497869@nixpkgs.nixlore.dev>
References: <497869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497869#issuecomment-4018917961
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497869`
Commit: [`0f7d42cf720c9dc800bfbb4ef1f4b39b8f4da3f7`](https://github.com/NixOS/nixpkgs/commit/0f7d42cf720c9dc800bfbb4ef1f4b39b8f4da3f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f7d42cf720c9dc800bfbb4ef1f4b39b8f4da3f7..pull/497869/head))
Merge: [`ebfd6dc21e20b672ccf9e24d4d0896f91e48a13d`](https://github.com/NixOS/nixpkgs/commit/ebfd6dc21e20b672ccf9e24d4d0896f91e48a13d)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/22820526137

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dino

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dino

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- dino

---

Error logs: `aarch64-darwin`

dino
<pre>1/2 Dino:Tests for omemo            FAIL            0.01s   killed by signal 6 SIGABRT
&gt;&gt;&gt; UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 LD_LIBRARY_PATH=/nix/build/nix-5811-1834400506/source/build/crypto-vala:/nix/build/nix-5811-1834400506/source/build/libdino:/nix/build/nix-5811-1834400506/source/build/xmpp-vala:/nix/build/nix-5811-1834400506/source/build/qlite ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=27 DYLD_LIBRARY_PATH=/nix/build/nix-5811-1834400506/source/build/crypto-vala:/nix/build/nix-5811-1834400506/source/build/libdino:/nix/build/nix-5811-1834400506/source/build/xmpp-vala:/nix/build/nix-5811-1834400506/source/build/qlite MESON_TEST_ITERATION=1 /nix/build/nix-5811-1834400506/source/build/plugins/omemo/omemo-test
 ✀
stderr:
dyld[41531]: Library not loaded: @rpath/omemo.dylib
  Referenced from: &lt;36FED3FE-9823-30BE-9DF0-977B1244385A&gt; /nix/build/nix-5811-1834400506/source/build/plugins/omemo/omemo-test
  Reason: tried: &#x27;/nix/build/nix-5811-1834400506/source/build/crypto-vala/omemo.dylib&#x27; (no such file), &#x27;/nix/build/nix-5811-1834400506/source/build/libdino/omemo.dylib&#x27; (no such file), &#x27;/nix/build/nix-5811-1834400506/source/build/xmpp-vala/omemo.dylib&#x27; (no such file), &#x27;/nix/build/nix-5811-1834400506/source/build/qlite/omemo.dylib&#x27; (no such file), &#x27;/nix/build/nix-5811-1834400506/source/build/plugins/omemo/../../crypto-vala/omemo.dylib&#x27; (no such file), &#x27;/nix/build/nix-5811-1834400506/source/build/plugins/omemo/../../libdino/omemo.dylib&#x27; (no such file), &#x27;/nix/build/nix-5811-1834400506/source/build/plugins/omemo/../../qlite/omemo.dylib&#x27; (no such file), &#x27;/nix/build/nix-5811-1834400506/source/build/plugins/omemo/../../xmpp-vala/omemo.dylib&#x27; (no such file), &#x27;$ORIGIN/omemo.dylib&#x27; (no such file), &#x27;/nix/build/nix-5811-1834400506/source/build/plugins/omemo/../../crypto-vala/omemo.dylib&#x27; (no such file), &#x27;/nix/build/nix-5811-1834400506/source/build/plugins/omemo/../../libdino/omemo.dylib&#x27; (no such file), &#x27;/nix/build/nix-5811-1834400506/source/build/plugins/omemo/../../qlite/omemo.dylib&#x27; (no such file), &#x27;/nix/build/nix-5811-1834400506/source/build/plugins/omemo/../../xmpp-vala/omemo.dylib&#x27; (no such file), &#x27;$ORIGIN/omemo.dylib&#x27; (no such file)

[2/2] 🌒 Dino:Tests for xmpp-vala                   0s
2/2 Dino:Tests for xmpp-vala        OK              0.07s

Summary of Failures:

1/2 Dino:Tests for omemo     FAIL            0.01s   killed by signal 6 SIGABRT

Ok:                1
Fail:              1

Full log written to /nix/build/nix-5811-1834400506/source/build/meson-logs/testlog.txt</pre>

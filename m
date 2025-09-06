From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Sat, 06 Sep 2025 00:00:34 +0000
Message-ID: <435249.c3260092737@nixpkgs.nixlore.dev>
In-Reply-To: <435249@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#issuecomment-3260092737
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435249`
Commit: [`61175e98cf06277efe91afcabcf549c2798e7aa4`](https://github.com/NixOS/nixpkgs/commit/61175e98cf06277efe91afcabcf549c2798e7aa4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61175e98cf06277efe91afcabcf549c2798e7aa4..pull/435249/head))
Merge: [`7338cd65cbcca0918dc068ae0f2dfd1a339fe514`](https://github.com/NixOS/nixpkgs/commit/7338cd65cbcca0918dc068ae0f2dfd1a339fe514)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/17506739578

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- muon
- muon.man
- muonStandalone
- muonStandalone.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- muon
- muon.man
- muonStandalone
- muonStandalone.man

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- muonStandalone
- muonStandalone.man

  :white_check_mark: 2 packages built:

- muon
- muon.man

---

Error logs: `x86_64-darwin`

muonStandalone
<pre>ok      8.52s project+objc+requires_python:objc/1 simple
ok      9.71s project+objc+requires_python:objc/3 objc args
ok     12.57s project+objc+requires_python:objc/2 nsstring
skip    5.08s project+objc+requires_python:objc/5 objfw
ok      8.30s project+objcpp+requires_python:objcpp/1 simple
ok     16.56s project+objc+requires_python:objc/4 c++ project objc subproject
ok      0.21s analyze:commands/copyfile.meson
ok      0.08s analyze:commands/coverage.meson
ok      0.10s analyze:commands/delete_suffix.meson
ok      0.11s analyze:commands/i18n/gettext.meson
ok      0.12s analyze:commands/i18n/itstool.meson
ok      0.38s analyze:commands/i18n/msgfmthelper.meson
ok      0.38s analyze:commands/vcs_tagger.meson
ok      0.11s analyze:lib/cmake_prelude.meson
ok      0.18s analyze:modules/_test.meson
ok      0.18s analyze:modules/gnome.meson
ok      0.16s analyze:modules/i18n.meson
ok      0.89s fmt:test_all_meson_files
ok     10.72s project+objcpp+requires_python:objcpp/2 objc++ args
skip    7.17s project+objcpp+requires_python:objcpp/3 objfw</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- muon
- muon.man
- muonStandalone
- muonStandalone.man

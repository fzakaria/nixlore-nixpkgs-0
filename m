From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Sat, 06 Sep 2025 00:49:59 +0000
Message-ID: <435249.c3260138041@nixpkgs.nixlore.dev>
In-Reply-To: <435249@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#issuecomment-3260138041
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435249`
Commit: [`51f499be9cff6cae8ae9246f930e2b449d1c940c`](https://github.com/NixOS/nixpkgs/commit/51f499be9cff6cae8ae9246f930e2b449d1c940c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51f499be9cff6cae8ae9246f930e2b449d1c940c..pull/435249/head))
Merge: [`2c217088d2930f2b248ed70da8bea6e2b5cbe785`](https://github.com/NixOS/nixpkgs/commit/2c217088d2930f2b248ed70da8bea6e2b5cbe785)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/17507205655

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
<pre>ok      5.24s project+objc+requires_python:objc/1 simple
ok      7.13s project+objc+requires_python:objc/2 nsstring
ok      5.09s project+objc+requires_python:objc/3 objc args
ok      7.99s project+objc+requires_python:objc/4 c++ project objc subproject
skip    3.10s project+objc+requires_python:objc/5 objfw
ok      5.04s project+objcpp+requires_python:objcpp/1 simple
ok      4.35s project+objcpp+requires_python:objcpp/2 objc++ args
skip    3.10s project+objcpp+requires_python:objcpp/3 objfw
ok      0.09s analyze:commands/copyfile.meson
ok      0.12s analyze:commands/coverage.meson
ok      0.14s analyze:commands/delete_suffix.meson
ok      0.13s analyze:commands/i18n/gettext.meson
ok      0.09s analyze:commands/i18n/itstool.meson
ok      0.14s analyze:commands/i18n/msgfmthelper.meson
ok      0.10s analyze:commands/vcs_tagger.meson
ok      0.09s analyze:lib/cmake_prelude.meson
ok      0.12s analyze:modules/_test.meson
ok      0.09s analyze:modules/gnome.meson
ok      0.09s analyze:modules/i18n.meson
ok      0.41s fmt:test_all_meson_files</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- muon
- muon.man
- muonStandalone
- muonStandalone.man

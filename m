From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Tue, 09 Sep 2025 01:51:36 +0000
Message-ID: <435249.c3268577801@nixpkgs.nixlore.dev>
In-Reply-To: <435249@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#issuecomment-3268577801
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435249 -p muon -p muon.tests -p muonStandalone`
Commit: [`5df02978ea774073fdf5ad7523d9dde858767413`](https://github.com/NixOS/nixpkgs/commit/5df02978ea774073fdf5ad7523d9dde858767413) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5df02978ea774073fdf5ad7523d9dde858767413..pull/435249/head))
Merge: [`7fab899274f89792e2816306d2273a1187aafe60`](https://github.com/NixOS/nixpkgs/commit/7fab899274f89792e2816306d2273a1187aafe60)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/17568428231

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- muon
- muon.man (muon.man.man)
- muon.tests.test
- muon.tests.test.man (muon.tests.test.man.man)
- muonStandalone

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- muon
- muon.man (muon.man.man)
- muon.tests.test
- muon.tests.test.man (muon.tests.test.man.man)
- muonStandalone

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- muon.tests.test
- muon.tests.test.man (muon.tests.test.man.man)

  :white_check_mark: 3 packages built:

- muon
- muon.man (muon.man.man)
- muonStandalone

---

Error logs: `x86_64-darwin`

muon.tests.test
<pre>ok      5.26s project+objc+requires_python:objc/1 simple
ok      6.98s project+objc+requires_python:objc/2 nsstring
ok      4.97s project+objc+requires_python:objc/3 objc args
ok      7.70s project+objc+requires_python:objc/4 c++ project objc subproject
skip    3.18s project+objc+requires_python:objc/5 objfw
ok      4.40s project+objcpp+requires_python:objcpp/1 simple
ok      4.38s project+objcpp+requires_python:objcpp/2 objc++ args
skip    3.29s project+objcpp+requires_python:objcpp/3 objfw
ok      0.09s analyze:commands/copyfile.meson
ok      0.09s analyze:commands/coverage.meson
ok      0.09s analyze:commands/delete_suffix.meson
ok      0.09s analyze:commands/i18n/gettext.meson
ok      0.10s analyze:commands/i18n/itstool.meson
ok      0.10s analyze:commands/i18n/msgfmthelper.meson
ok      0.14s analyze:commands/vcs_tagger.meson
ok      0.10s analyze:lib/cmake_prelude.meson
ok      0.13s analyze:modules/_test.meson
ok      0.15s analyze:modules/gnome.meson
ok      0.10s analyze:modules/i18n.meson
ok      0.52s fmt:test_all_meson_files</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- muon
- muon.man (muon.man.man)
- muon.tests.test
- muon.tests.test.man (muon.tests.test.man.man)
- muonStandalone

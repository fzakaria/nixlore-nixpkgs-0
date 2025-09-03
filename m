From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Wed, 03 Sep 2025 12:22:00 +0000
Message-ID: <435249.c3249022060@nixpkgs.nixlore.dev>
In-Reply-To: <435249@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#issuecomment-3249022060
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435249`
Commit: [`b2dd581bd31e5b5370fff8b45423c41d1ce2608b`](https://github.com/NixOS/nixpkgs/commit/b2dd581bd31e5b5370fff8b45423c41d1ce2608b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2dd581bd31e5b5370fff8b45423c41d1ce2608b..pull/435249/head))
Merge: [`dd055bb6c6cb162e6de3a9dd7eea97cd36eabc9d`](https://github.com/NixOS/nixpkgs/commit/dd055bb6c6cb162e6de3a9dd7eea97cd36eabc9d)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/17432492669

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
<pre>ok     11.20s project+objc+requires_python:objc/1 simple
ok      9.55s project+objc+requires_python:objc/2 nsstring
skip    4.83s project+objc+requires_python:objc/5 objfw
ok      7.53s project+objcpp+requires_python:objcpp/1 simple
ok      0.12s analyze:commands/copyfile.meson
ok      0.12s analyze:commands/coverage.meson
ok      0.16s analyze:commands/delete_suffix.meson
ok      0.12s analyze:commands/i18n/gettext.meson
ok      0.11s analyze:commands/i18n/itstool.meson
ok      0.12s analyze:commands/i18n/msgfmthelper.meson
ok      0.11s analyze:commands/vcs_tagger.meson
ok      0.17s analyze:lib/cmake_prelude.meson
ok      0.18s analyze:modules/_test.meson
ok      8.79s project+objc+requires_python:objc/3 objc args
ok      0.15s analyze:modules/gnome.meson
ok      0.15s analyze:modules/i18n.meson
ok      0.62s fmt:test_all_meson_files
ok      9.15s project+objcpp+requires_python:objcpp/2 objc++ args
skip    6.07s project+objcpp+requires_python:objcpp/3 objfw
ok     12.20s project+objc+requires_python:objc/4 c++ project objc subproject</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- muon
- muon.man
- muonStandalone
- muonStandalone.man

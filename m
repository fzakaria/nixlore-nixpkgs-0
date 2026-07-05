From: "benjajaja" <benjajaja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] mdfried: 0.15.0 -> 0.22.4 [backport to 26.05]
Date: Sun, 05 Jul 2026 10:07:05 +0000
Message-ID: <538634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538634
X-GitHub-Login: benjajaja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of master commits to release-26.05, cherry-picked with `-x`:

- `25fa18a45834` — mdfried: 0.15.0 -> 0.22.0
- `1c95683621db` — mdfried: 0.22.0 -> 0.22.2
- `9b73ac2bfce5` — mdfried: add pdf support
- `32f67766fba3` — mdfried: 0.22.2 -> 0.22.4
- `4af074100f49` — mdfried: move env variables into env for structuredAttrs

No breaking changes; adds new features (syntax highlighting, image rendering improvements, PDF rendering via mupdf).

Resolves #538621

---
GitHub: https://github.com/NixOS/nixpkgs/pull/538634
base-commit: 25bcde80dd605c73bf4d4b8b0c220af9d92fd8d5

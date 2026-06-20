From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pynput: unbreak on darwin; add pyobjc-framework-{CoreText,ApplicationServices}
Date: Sat, 20 Jun 2026 18:59:40 +0000
Message-ID: <531586.c4759687793@nixpkgs.nixlore.dev>
In-Reply-To: <531586@nixpkgs.nixlore.dev>
References: <531586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531586#issuecomment-4759687793
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested event capture on aarch64-darwin and mouse/keyboard work.

skipping lerobot due to an unrelated darwin×OMP issue, will put up a PR for it.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531586 --skip-package-regex .*lerobot.*`
Commit: `595103c57c4d13554ae0a60c3ec22021822dcaf2`

---
### `aarch64-darwin`

  :white_check_mark: 9 packages built:

- aw-watcher-afk
- bitwarden-menu
- pokete
- python313Packages.pynput
- python313Packages.pyobjc-framework-ApplicationServices
- python313Packages.pyobjc-framework-CoreText
- python314Packages.pynput
- python314Packages.pyobjc-framework-ApplicationServices
- python314Packages.pyobjc-framework-CoreText

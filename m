From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: fix icons on Linux
Date: Mon, 05 Jan 2026 07:48:49 +0000
Message-ID: <477050.c3709300118@nixpkgs.nixlore.dev>
In-Reply-To: <477050@nixpkgs.nixlore.dev>
References: <477050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477050#issuecomment-3709300118
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477050`
Commit: `ac46ef950c3be8763f3562cc726cc3fff4df6f2f`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- lmstudio
- nixpkgs-manual

Icons are there now:
```
$ ls ./results/lmstudio-x86_64-linux/share/icons/hicolor/*/*
./results/lmstudio-x86_64-linux/share/icons/hicolor/128x128/apps:
lm-studio.png

./results/lmstudio-x86_64-linux/share/icons/hicolor/16x16/apps:
lm-studio.png

./results/lmstudio-x86_64-linux/share/icons/hicolor/256x256/apps:
lm-studio.png

./results/lmstudio-x86_64-linux/share/icons/hicolor/32x32/apps:
lm-studio.png

./results/lmstudio-x86_64-linux/share/icons/hicolor/48x48/apps:
lm-studio.png

./results/lmstudio-x86_64-linux/share/icons/hicolor/64x64/apps:
lm-studio.png
```

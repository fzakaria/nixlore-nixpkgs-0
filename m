From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: fix build with gcc15
Date: Wed, 03 Dec 2025 06:53:54 +0000
Message-ID: <467386.c3605361055@nixpkgs.nixlore.dev>
In-Reply-To: <467386@nixpkgs.nixlore.dev>
References: <467386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467386#issuecomment-3605361055
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467386`
Commit: `10d37a8c4145064b143305b9610979a1bf313f26`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- glom
- glom.dev
- glom.devdoc
- glom.doc
- glom.lib

  :x: 2 packages failed to build:

- hqplayer-desktop
- hqplayer-desktop.doc

  :white_check_mark: 7 packages built:

- denemo
- evince
- evince.dev
- evince.devdoc
- phosh
- phosh-mobile-settings
- sushi

---

`src` for `hqplayer-desktop` is gone, so it does not build on `master`:
```text
trying https://signalyst.com/bins/noble/hqplayer5desktop_5.13.0-35_amd64.deb
curl: (22) The requested URL returned error: 404
```

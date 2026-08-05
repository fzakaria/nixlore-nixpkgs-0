From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gomuks(-(web|desktop))?`: refactor
Date: Wed, 05 Aug 2026 18:35:24 +0000
Message-ID: <549626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549626
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `gomuks` is shipped in `nixpkgs` in three versions: the old (unmaintained and abandoned upstream) `gomuks`, and the two tightly knit packages `gomuks-web` and its electron wrapper `gomuks-desktop`. This causes some maintainability issues as I've encountered in #547270 . I think the solution I proposed there, while working as expected, is not ideal.

I propose that, like what happened for `river`, the old TUI `gomuks` be moved to `gomuks-classic` and that the two packages `gomuks-{web,desktop}`, who share source and version, be packaged as subpackages of an abstract (does such a notion exist?) package `gomuks`.

I am willing to work on this, but have no idea where to start from, so ideas and comments are very much welcome.

cc @thetayloredman @katjakwast @chvp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549626

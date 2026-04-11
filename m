From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: COSMIC - Handle polkit upgrade from 126 -> 127
Date: Sat, 11 Apr 2026 03:45:38 +0000
Message-ID: <508829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508829
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the SUID binary was dropped from polkit v126 and upstream (Pop!_OS) ships v126, there isn't an _active_ effort to update `cosmic-osd` to add support for the new socket-based communications.

Though upstream won't work on it unless they have to (when Pop!_OS ships polkit v127), they are open to PRs.

This issue is to track that effort and unbreak the broken workflow in the removal of the polkit SUID binary, in context of NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508829

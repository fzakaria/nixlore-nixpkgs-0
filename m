From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: r2modman: hide "update available" banner
Date: Thu, 04 Dec 2025 01:36:00 +0000
Message-ID: <467682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467682
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice if we could hide this update banner, since the version in nixos is pinned anyway, and the banner takes up a ton of screen space. I naively hide it myself just by adding
```nix
substituteInPlace src/pages/Manager.vue
  --replace-fail "<div class='notification is-warning' v-if=\"portableUpdateAvailable\">" \
  "<div style='display: none;'>"
```
but it would be nice to have this (or a more proper equivalent) in nixpkgs itself. Pinging r2modman maintainer @huantianad for input.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467682

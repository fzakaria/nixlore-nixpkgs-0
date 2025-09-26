From: "elde-n" <elde-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sway: unnecessary dependency on swaybg
Date: Fri, 26 Sep 2025 15:33:24 +0000
Message-ID: <446378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446378
X-GitHub-Login: elde-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sway and swayfx hard depend on optional dependency `swaybg`.
For people who use alternative wallpaper daemons, having `swaybg` installed and run in the background is wasteful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446378

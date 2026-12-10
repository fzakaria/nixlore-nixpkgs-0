From: "FerranAD" <FerranAD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restore rose-pine-gtk-theme with GTK 3 and GTK 4 support
Date: Thu, 10 Dec 2026 10:31:31 +0000
Message-ID: <600274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600274
X-GitHub-Login: FerranAD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could `rose-pine-gtk-theme` be restored for GTK 3 and GTK 4? Nixpkgs removed it in the Murrine cleanup (#544598), but upstream v2.2.0 already ships GTK 3 and GTK 4 assets. The former derivation copied those assets directly, so a restored package could keep the existing theme names and drop the GTK 2 dependencies. Follow-up to #549887.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600274

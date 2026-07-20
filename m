From: "venishgb" <venishgb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Numlock on at startup
Date: Mon, 20 Jul 2026 11:42:51 +0000
Message-ID: <543827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543827
X-GitHub-Login: venishgb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# ─── DESKTOP ────────────────────────────────────────────────────────
  services.displayManager.sddm = {
    enable = true;
    settings.General.Numlock = "on";
  };

still the numlock doesn't switch on at startup and we have to click it

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543827

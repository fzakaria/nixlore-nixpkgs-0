From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/44] qtstyleplugin-kvantum: make kwindowsystem dependency optional
Date: Sun, 26 Apr 2026 12:57:08 +0000
Message-ID: <513691.patch.e857ff626849@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/e857ff6268495adb03af23e47e7207cca207c7c0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qtstyleplugin-kvantum/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
index fc9122f5cd72..61be4606df9d 100644
--- a/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
+++ b/pkgs/development/libraries/qtstyleplugin-kvantum/default.nix
@@ -8,7 +8,7 @@
   qtbase,
   qtsvg,
   qtx11extras ? null, # Qt 5 only
-  kwindowsystem,
+  kwindowsystem ? null, # Qt 6 only
   qtwayland,
   libx11,
   libxext,

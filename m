From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.steam: Remove weirdrock from maintainers
Date: Fri, 05 Jun 2026 10:12:35 +0000
Message-ID: <528328.patch.1d8973719ecd@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328/commits/1d8973719ecde704c020667f79b7634a1f9662d9
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Request for removal: https://github.com/NixOS/nixpkgs/pull/528328#pullrequestreview-4527961416.
---
 pkgs/development/python-modules/steam/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/steam/default.nix b/pkgs/development/python-modules/steam/default.nix
index 0a19c24d0382..cab291b8b065 100644
--- a/pkgs/development/python-modules/steam/default.nix
+++ b/pkgs/development/python-modules/steam/default.nix
@@ -45,6 +45,8 @@ buildPythonPackage rec {
     homepage = "https://github.com/ValvePython/steam";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ weirdrock ];
+    maintainers = with lib.maintainers; [
+      adda
+    ];
   };
 }

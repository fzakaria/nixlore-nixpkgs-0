From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.proton-vpn-daemon: add HeitorAugustoLN as maintainer
Date: Thu, 22 Jan 2026 02:37:25 +0000
Message-ID: <482519.patch.85d2c52c9f78@nixpkgs.nixlore.dev>
In-Reply-To: <482519@nixpkgs.nixlore.dev>
References: <482519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482519/commits/85d2c52c9f7801986b67aa2e1f4479732d70586d
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/proton-vpn-daemon/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/proton-vpn-daemon/default.nix b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
index 9569404ae8e1..de6a1b6d9570 100644
--- a/pkgs/development/python-modules/proton-vpn-daemon/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
@@ -89,6 +89,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/ProtonVPN/proton-vpn-daemon";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ anthonyroussel ];
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      HeitorAugustoLN
+    ];
   };
 }

From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] proton-vpn-cli: add schembriaiden as maintainer
Date: Mon, 30 Nov 2026 11:34:40 +0000
Message-ID: <595520.patch.6790df134213@nixpkgs.nixlore.dev>
In-Reply-To: <595520@nixpkgs.nixlore.dev>
References: <595520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595520/commits/6790df13421329099c705ef53dfbc6e032454619
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-vpn-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/proton-vpn-cli/package.nix b/pkgs/by-name/pr/proton-vpn-cli/package.nix
index 4a6e94094421..e3b21c5fcbad 100644
--- a/pkgs/by-name/pr/proton-vpn-cli/package.nix
+++ b/pkgs/by-name/pr/proton-vpn-cli/package.nix
@@ -66,6 +66,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/ProtonVPN/proton-vpn-cli";
     license = lib.licenses.gpl3Plus;
     mainProgram = "protonvpn";
-    maintainers = with lib.maintainers; [ anthonyroussel ];
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      schembriaiden
+    ];
   };
 })

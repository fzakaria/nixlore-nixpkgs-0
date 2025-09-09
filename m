From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lazyjj: add GaetanLepage to maintainers
Date: Tue, 09 Sep 2025 20:28:12 +0000
Message-ID: <441579.patch.165dbafc0d1b@nixpkgs.nixlore.dev>
In-Reply-To: <441579@nixpkgs.nixlore.dev>
References: <441579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441579/commits/165dbafc0d1b57aa935f6983a98b90742af75709
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyjj/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lazyjj/package.nix b/pkgs/by-name/la/lazyjj/package.nix
index 2a56c13eb68f..c3edc36842a5 100644
--- a/pkgs/by-name/la/lazyjj/package.nix
+++ b/pkgs/by-name/la/lazyjj/package.nix
@@ -49,6 +49,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/Cretezy/lazyjj/releases/tag/v${finalAttrs.version}";
     mainProgram = "lazyjj";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ colemickens ];
+    maintainers = with lib.maintainers; [
+      colemickens
+      GaetanLepage
+    ];
   };
 })

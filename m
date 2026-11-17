From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] jolt: add yogthos as maintainer
Date: Tue, 17 Nov 2026 02:22:54 +0000
Message-ID: <589285.patch.1b4d99207a30@nixpkgs.nixlore.dev>
In-Reply-To: <589285@nixpkgs.nixlore.dev>
References: <589285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589285/commits/1b4d99207a30d5f86e01d7bd04ab84bd5d1af8a0
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jolt/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/jolt/package.nix b/pkgs/by-name/jo/jolt/package.nix
index f117cf24159a..c5f8916bd324 100644
--- a/pkgs/by-name/jo/jolt/package.nix
+++ b/pkgs/by-name/jo/jolt/package.nix
@@ -90,7 +90,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/jolt-lang/jolt";
     changelog = "https://github.com/jolt-lang/jolt/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.epl20;
-    maintainers = with lib.maintainers; [ crimeminister ];
+    maintainers = with lib.maintainers; [
+      crimeminister
+      yogthos
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "jolt";
   };

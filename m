From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] digital: add miniharinn to maintainers
Date: Thu, 01 Oct 2026 13:13:21 +0000
Message-ID: <569027.patch.2bbf70a5cf0f@nixpkgs.nixlore.dev>
In-Reply-To: <569027@nixpkgs.nixlore.dev>
References: <569027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569027/commits/2bbf70a5cf0f167026872b2f53a7ab709f11fbfa
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/digital/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/digital/package.nix b/pkgs/by-name/di/digital/package.nix
index 754d8e5fbfa7..a2f8a70d0d98 100644
--- a/pkgs/by-name/di/digital/package.nix
+++ b/pkgs/by-name/di/digital/package.nix
@@ -83,6 +83,9 @@ maven.buildMavenPackage (finalAttrs: {
     mainProgram = "digital";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ Dettorer ];
+    maintainers = with lib.maintainers; [
+      Dettorer
+      miniharinn
+    ];
   };
 })

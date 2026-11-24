From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sydbox: add hmenke as maintainer
Date: Tue, 24 Nov 2026 15:00:55 +0000
Message-ID: <592611.patch.4299f35ed59d@nixpkgs.nixlore.dev>
In-Reply-To: <592611@nixpkgs.nixlore.dev>
References: <592611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592611/commits/4299f35ed59dcd6fe398ead2d693f6c10857415d
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sydbox/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index b1afd37a449e..209d0790caac 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -117,7 +117,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://gitlab.exherbo.org/sydbox/sydbox";
     changelog = "https://gitlab.exherbo.org/sydbox/sydbox/-/blob/${finalAttrs.src.tag}/ChangeLog.md";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ getchoo ];
+    maintainers = with lib.maintainers; [
+      getchoo
+      hmenke
+    ];
     mainProgram = "syd";
     platforms = lib.platforms.linux;
   };

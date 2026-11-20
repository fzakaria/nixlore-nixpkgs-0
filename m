From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] autobrr: add connor-grady as maintainer
Date: Fri, 20 Nov 2026 18:28:12 +0000
Message-ID: <590949.patch.2096ad86e141@nixpkgs.nixlore.dev>
In-Reply-To: <590949@nixpkgs.nixlore.dev>
References: <590949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590949/commits/2096ad86e141f98af01c9e1c9ec5ed580d667781
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autobrr/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
index 6cf79d65e555..4d31d1b4e47f 100644
--- a/pkgs/by-name/au/autobrr/package.nix
+++ b/pkgs/by-name/au/autobrr/package.nix
@@ -100,7 +100,10 @@ buildGo127Module (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     homepage = "https://autobrr.com/";
     changelog = "https://autobrr.com/release-notes/v${finalAttrs.version}";
-    maintainers = with lib.maintainers; [ av-gal ];
+    maintainers = with lib.maintainers; [
+      av-gal
+      connor-grady
+    ];
     mainProgram = "autobrr";
     platforms = with lib.platforms; darwin ++ freebsd ++ linux;
   };

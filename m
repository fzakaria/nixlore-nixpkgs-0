From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bibletime: adopt by skohtv
Date: Fri, 02 Oct 2026 10:58:08 +0000
Message-ID: <569398.patch.b5be7a77a04f@nixpkgs.nixlore.dev>
In-Reply-To: <569398@nixpkgs.nixlore.dev>
References: <569398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569398/commits/b5be7a77a04fdc8e0a024992bfea2996eeb0a3e5
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibletime/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bibletime/package.nix b/pkgs/by-name/bi/bibletime/package.nix
index 8c2e8453f3d3..327937c4d8b2 100644
--- a/pkgs/by-name/bi/bibletime/package.nix
+++ b/pkgs/by-name/bi/bibletime/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Powerful cross platform Bible study tool";
     license = lib.licenses.gpl2Plus;
     mainProgram = "bibletime";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.skohtv ];
     platforms = lib.platforms.linux;
   };
 })

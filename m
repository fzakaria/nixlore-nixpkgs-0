From: "Jamie Quigley" <jamie@quigley.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dr14_tmeter: add sciencentistguy as maintainer
Date: Wed, 05 Nov 2025 20:10:16 +0000
Message-ID: <458923.patch.652e724f68fd@nixpkgs.nixlore.dev>
In-Reply-To: <458923@nixpkgs.nixlore.dev>
References: <458923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458923/commits/652e724f68fd2025d1b3a1a95d16884ee5641ca8
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dr14_tmeter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/dr14_tmeter/package.nix b/pkgs/by-name/dr/dr14_tmeter/package.nix
index 09daa19712ad..887c046e2d13 100644
--- a/pkgs/by-name/dr/dr14_tmeter/package.nix
+++ b/pkgs/by-name/dr/dr14_tmeter/package.nix
@@ -35,6 +35,6 @@ python3Packages.buildPythonApplication {
     mainProgram = "dr14_tmeter";
     license = lib.licenses.gpl3Plus;
     homepage = "http://dr14tmeter.sourceforge.net/";
-    maintainers = [ ];
+    maintainers = with maintainers; [ sciencentistguy ];
   };
 }

From: "Jamie Quigley" <jamie@quigley.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dr14_t.meter: update homepage
Date: Wed, 05 Nov 2025 20:10:17 +0000
Message-ID: <458923.patch.8f58d081214c@nixpkgs.nixlore.dev>
In-Reply-To: <458923@nixpkgs.nixlore.dev>
References: <458923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458923/commits/8f58d081214cf2bbc9f310939fcda0c96a81761b
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dr14_tmeter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/dr14_tmeter/package.nix b/pkgs/by-name/dr/dr14_tmeter/package.nix
index 887c046e2d13..921b920cc613 100644
--- a/pkgs/by-name/dr/dr14_tmeter/package.nix
+++ b/pkgs/by-name/dr/dr14_tmeter/package.nix
@@ -33,8 +33,8 @@ python3Packages.buildPythonApplication {
   meta = {
     description = "Compute the DR14 of a given audio file according to the procedure described by the Pleasurize Music Foundation";
     mainProgram = "dr14_tmeter";
+    homepage = "https://github.com/hboetes/dr14_t.meter";
+    maintainers = with lib.maintainers; [ sciencentistguy ];
     license = lib.licenses.gpl3Plus;
-    homepage = "http://dr14tmeter.sourceforge.net/";
-    maintainers = with maintainers; [ sciencentistguy ];
   };
 }

From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.omemo-dr: update upstream repository
Date: Mon, 21 Sep 2026 10:32:52 +0000
Message-ID: <565492.patch.1dabdb200cf6@nixpkgs.nixlore.dev>
In-Reply-To: <565492@nixpkgs.nixlore.dev>
References: <565492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565492/commits/1dabdb200cf6eb853e11d1860dd94aa5c2602bc0
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/omemo-dr/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/omemo-dr/default.nix b/pkgs/development/python-modules/omemo-dr/default.nix
index 7c33e56c1dd5..3e8952779795 100644
--- a/pkgs/development/python-modules/omemo-dr/default.nix
+++ b/pkgs/development/python-modules/omemo-dr/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitLab {
-    domain = "dev.gajim.org";
     owner = "gajim";
     repo = "omemo-dr";
     tag = "v${version}";
@@ -34,9 +33,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "OMEMO Double Ratchet";
-    homepage = "https://dev.gajim.org/gajim/omemo-dr/";
-    changelog = "https://dev.gajim.org/gajim/omemo-dr/-/blob/v${version}/CHANGELOG.md";
+    homepage = "https://gitlab.com/gajim/omemo-dr/";
+    changelog = "https://gitlab.com/gajim/omemo-dr/-/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ haansn08 ];
   };
 }

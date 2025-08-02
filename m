From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inform: 1.34 -> 1.35
Date: Sat, 02 Aug 2025 18:29:31 +0000
Message-ID: <430434.patch.aaef3fe5a81e@nixpkgs.nixlore.dev>
In-Reply-To: <430434@nixpkgs.nixlore.dev>
References: <430434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430434/commits/aaef3fe5a81e484da6d7cc22a222626c7e8a1cae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inform/default.nix b/pkgs/development/python-modules/inform/default.nix
index 466efab6c4ea..cebf54bbf486 100644
--- a/pkgs/development/python-modules/inform/default.nix
+++ b/pkgs/development/python-modules/inform/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "inform";
-  version = "1.34";
+  version = "1.35";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "KenKundert";
     repo = "inform";
     tag = "v${version}";
-    hash = "sha256-s4aaCCRwAUL/rISLNEEYfbXnNTS7MeQ1DfjRK1EPk6U=";
+    hash = "sha256-FQc8R4MJ5RKJi70ADboy2Lw6IwLaI3hup60GcnPxV60=";
   };
 
   nativeBuildInputs = [ flit-core ];

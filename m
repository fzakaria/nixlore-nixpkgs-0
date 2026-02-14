From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmlformat: 1.9-unstable-2021-09-15 -> 1.9-unstable-2026-02-12
Date: Sat, 14 Feb 2026 03:50:42 +0000
Message-ID: <490287.patch.31306e29153b@nixpkgs.nixlore.dev>
In-Reply-To: <490287@nixpkgs.nixlore.dev>
References: <490287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490287/commits/31306e29153b4ec7b6ea751b36707aaae03b15ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlformat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xm/xmlformat/package.nix b/pkgs/by-name/xm/xmlformat/package.nix
index 52fd2d20623a..df0c292cc1aa 100644
--- a/pkgs/by-name/xm/xmlformat/package.nix
+++ b/pkgs/by-name/xm/xmlformat/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "xmlformat";
-  version = "1.9-unstable-2021-09-15";
+  version = "1.9-unstable-2026-02-12";
 
   src = fetchFromGitHub {
     owner = "someth2say";
     repo = "xmlformat";
-    rev = "15a22213b341ab2800806f052a32d29898fecaad";
-    hash = "sha256-XCjvGeMerSqyMaVEu6EvLuwgsOxZ/v6ahgFCbzRqC7w=";
+    rev = "172a7db1bde6abe91836048a20afe2805a963e76";
+    hash = "sha256-gtG4PaSqrnRoUWiVtrs8/k3qc8j8++5eJj9pqEo20Bk=";
   };
 
   buildInputs = [ perl ];

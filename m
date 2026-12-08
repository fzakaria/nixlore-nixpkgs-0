From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] par-lang: 0-unstable-2026-11-15 -> 0-unstable-2026-12-08
Date: Tue, 08 Dec 2026 23:07:06 +0000
Message-ID: <599624.patch.1d0e8c7e3829@nixpkgs.nixlore.dev>
In-Reply-To: <599624@nixpkgs.nixlore.dev>
References: <599624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599624/commits/1d0e8c7e382958add0b6dac8526d10a8a9c243b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/par-lang/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/par-lang/package.nix b/pkgs/by-name/pa/par-lang/package.nix
index 0a2bcbc91564..0aaf811d9a4a 100644
--- a/pkgs/by-name/pa/par-lang/package.nix
+++ b/pkgs/by-name/pa/par-lang/package.nix
@@ -21,13 +21,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "par-lang";
-  version = "0-unstable-2026-11-15";
+  version = "0-unstable-2026-12-08";
 
   src = fetchFromGitHub {
     owner = "par-team";
     repo = "par-lang";
-    rev = "df2a3641f8cef6f7cc01757e7dbc548391268083";
-    hash = "sha256-8Z7KHyqVwahzHCqecV96dY2Gx1yq7L/sidVu2kMsEy8=";
+    rev = "78f58f8627b3f390e1250759d1bfc1fc52a5acea";
+    hash = "sha256-EyYTqvLL/uJ+CfvBTAqfl6KpBqbtvOXru8/6oboqark=";
   };
 
   cargoHash = "sha256-9+iNzC+1n3UT5NBo8ZuutAr0Z7iQPqIKgLD2FWwC10g=";

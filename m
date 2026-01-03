From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slade-unstable: 3.2.9-unstable-2025-12-26 -> 3.2.9-unstable-2026-01-03
Date: Sat, 03 Jan 2026 06:58:07 +0000
Message-ID: <476517.patch.88e6f7cb9d32@nixpkgs.nixlore.dev>
In-Reply-To: <476517@nixpkgs.nixlore.dev>
References: <476517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476517/commits/88e6f7cb9d320e514d9d08e6b4cc5964849fdb3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slade-unstable/package.nix b/pkgs/by-name/sl/slade-unstable/package.nix
index 3de4868c10a0..2106f404ffdb 100644
--- a/pkgs/by-name/sl/slade-unstable/package.nix
+++ b/pkgs/by-name/sl/slade-unstable/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation {
   pname = "slade";
-  version = "3.2.9-unstable-2025-12-26";
+  version = "3.2.9-unstable-2026-01-03";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "23c0c881780316304e4441e3f910f9db2b1ea2f9";
-    hash = "sha256-egzcc1rqlZdUAjyumHXqmL6XP3G6YzkS2iaX48ZBJiA=";
+    rev = "2f67a4aed53fdd97aabfafa103ff120df5f73b3c";
+    hash = "sha256-eb9UBHws9VFcYIc5ONcbjoM56zHKwETUyaSIZBAgRHo=";
   };
 
   nativeBuildInputs = [

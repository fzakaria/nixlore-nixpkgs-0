From: "Cryolitia PukNgae" <cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gridtracker2: 2.260723.0 -> 2.261019.5
Date: Fri, 23 Oct 2026 09:52:47 +0000
Message-ID: <577737.patch.7cdc6330aa3d@nixpkgs.nixlore.dev>
In-Reply-To: <577737@nixpkgs.nixlore.dev>
References: <577737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577737/commits/7cdc6330aa3d091a741324dbcd5e420312f4fc9e
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridtracker2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gridtracker2/package.nix b/pkgs/by-name/gr/gridtracker2/package.nix
index 12f158f4194b..f0c674617d7a 100644
--- a/pkgs/by-name/gr/gridtracker2/package.nix
+++ b/pkgs/by-name/gr/gridtracker2/package.nix
@@ -11,16 +11,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "gridtracker2";
-  version = "2.260723.0";
+  version = "2.261019.5";
 
   src = fetchFromGitLab {
     owner = "gridtracker.org";
     repo = "gridtracker2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BfUJhkw242Gu8gxCeDiIzpTiuToBSlKlI5+Z5Ae1kdE=";
+    hash = "sha256-u6Yg1ZKSIsotOZg4n1dZM4X1hyY9J3PVJEm29S4ykYo=";
   };
 
-  npmDepsHash = "sha256-5h3bswjVf/8JHhwHRFTUfydN7XXtWbxNHTZ0mLL7RT8=";
+  npmDepsHash = "sha256-N9ldnxV+mW8AfpF84iNXqrTRH0VwR2til+M2CkYhXZg=";
 
   nativeBuildInputs = [
     makeBinaryWrapper

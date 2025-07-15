From: "geodic" <th3geodic@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] tabby-terminal: format files
Date: Tue, 15 Jul 2025 01:02:04 +0000
Message-ID: <425256.patch.07b6c56d78ce@nixpkgs.nixlore.dev>
In-Reply-To: <425256@nixpkgs.nixlore.dev>
References: <425256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425256/commits/07b6c56d78ce8d9f78c49eccc5866423ab4858a3
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 10 +++++-----
 pkgs/by-name/ta/tabby-terminal/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e2601d0a9512..78afff0200a3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9099,11 +9099,11 @@
     keys = [ { fingerprint = "386E D1BF 848A BB4A 6B4A  3C45 FC83 907C 125B C2BC"; } ];
   };
   geodic = {
-  	name = "geodic";
-  	email = "th3geodic@proton.me";
-  	matrix = "@geodic:matrix.org";
-  	github = "geodic";
-  	githubId = 64704703;
+    name = "geodic";
+    email = "th3geodic@proton.me";
+    matrix = "@geodic:matrix.org";
+    github = "geodic";
+    githubId = 64704703;
   };
   geoffreyfrogeye = {
     name = "Geoffrey Frogeye";
diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
index f9e2cad06604..a259d583c373 100644
--- a/pkgs/by-name/ta/tabby-terminal/package.nix
+++ b/pkgs/by-name/ta/tabby-terminal/package.nix
@@ -26,8 +26,8 @@
 
 let
   version = "1.0.233";
-  fullVersion = "1.0.223-unstable-2025-05-24" ;
-  
+  fullVersion = "1.0.223-unstable-2025-05-24";
+
   src = fetchFromGitHub {
     owner = "Eugeny";
     repo = "tabby";

From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/22] zotero: 8.0-unstable -> 8.0.0
Date: Fri, 23 Jan 2026 15:16:42 +0000
Message-ID: <483099.patch.845342dee5a8@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099/commits/845342dee5a83995b032df576828d35435439286
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index e714109ee265..54bb6e4e67ad 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -22,13 +22,13 @@ let
   nodejs = nodejs_20;
 
   pname = "zotero";
-  version = "8.0-unstable-2026-01-06";
+  version = "8.0.0";
 
   src = fetchFromGitHub {
     owner = "zotero";
     repo = "zotero";
-    rev = "8c8da79116b97a8221d4ab223c769ce3e0f26332";
-    hash = "sha256-I5gaxzgN+mHSLqV3AJmXCLhKHEh2EmEw2/sf+YRURIk=";
+    tag = version;
+    hash = "sha256-SG5fTsQgtVX8Pmla2W91sETSR1D7ThmnrdUQwycNsPA=";
     fetchSubmodules = true;
   };
 

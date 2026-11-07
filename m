From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zotero: 10.0.8 -> 10.0.9
Date: Sat, 07 Nov 2026 15:54:12 +0000
Message-ID: <584547.patch.4e152189776b@nixpkgs.nixlore.dev>
In-Reply-To: <584547@nixpkgs.nixlore.dev>
References: <584547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584547/commits/4e152189776ba2ddc9abc09535507584c9a9fb53
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 8fc5a9bf3e34..7da51213423b 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -49,14 +49,14 @@ let
   };
 
   pname = "zotero";
-  version = "10.0.8";
+  version = "10.0.9";
 
   src = fetchFromGitHub {
     owner = "zotero";
     repo = "zotero";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-wHcMOTb6cLY1NoDBtsYQPFAShN5qrJA51WgTEsmMlWA=";
+    hash = "sha256-obcPnD+Guryg8i/oI5EpizC20Ev6NNew0abH6yk5KHo=";
   };
 
   pdf-js = buildNpmPackage {

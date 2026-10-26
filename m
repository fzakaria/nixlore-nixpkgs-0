From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-red: 4.1.16 -> 4.1.17
Date: Mon, 26 Oct 2026 02:30:57 +0000
Message-ID: <579054.patch.a519a357d0d1@nixpkgs.nixlore.dev>
In-Reply-To: <579054@nixpkgs.nixlore.dev>
References: <579054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579054/commits/a519a357d0d1150b0d9db68ff8ba47eafbe1aa06
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/node-red/node-red/blob/4.1.17/CHANGELOG.md
---
 pkgs/by-name/no/node-red/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
index 982f6ea56e0f..67d08cc61265 100644
--- a/pkgs/by-name/no/node-red/package.nix
+++ b/pkgs/by-name/no/node-red/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage rec {
   pname = "node-red";
-  version = "4.1.16";
+  version = "4.1.17";
 
   src = fetchFromGitHub {
     owner = "node-red";
     repo = "node-red";
     tag = version;
-    hash = "sha256-eAktmP5TLsxZxrrMIqgXTfv6CjZuxL/8TW/5siDic9o=";
+    hash = "sha256-l6/HghHdxEekBVjUSiGYB1ooDf5S6/qEyyUKyuC9eGE=";
   };
 
-  npmDepsHash = "sha256-L/UyMM8NHEcMtotTXEJAKg2BZSjCbDQRyBJLr7KrooY=";
+  npmDepsHash = "sha256-TjZNp0pCgO9MBq5LyVHspBhYwnwhDAMPczyUa9mTRzc=";
 
   postPatch =
     let

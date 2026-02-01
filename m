From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dcv: fix version
Date: Sun, 01 Feb 2026 11:47:59 +0000
Message-ID: <485907.patch.9bac9d4f2e40@nixpkgs.nixlore.dev>
In-Reply-To: <485907@nixpkgs.nixlore.dev>
References: <485907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485907/commits/9bac9d4f2e403cf0326f628eec3d9ded6e2ef4fb
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 220357fb2bd7cdabb87bcf4ab6b22093c15294f1)
---
 pkgs/by-name/dc/dcv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dc/dcv/package.nix b/pkgs/by-name/dc/dcv/package.nix
index 7e85c9d00b83..870f3b715247 100644
--- a/pkgs/by-name/dc/dcv/package.nix
+++ b/pkgs/by-name/dc/dcv/package.nix
@@ -6,12 +6,12 @@
 
 buildGoModule (finalAttrs: {
   pname = "dcv";
-  version = "v0.3.1";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "tokuhirom";
     repo = "dcv";
-    tag = "${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-OwfGZq+ce6RNb5dhNHsQ15iMPoEp7QlaYIUVYIiVqmI=";
   };
 

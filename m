From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: 0-unstable-2026-01-27 -> 0-unstable-2026-01-31
Date: Sun, 01 Feb 2026 11:13:03 +0000
Message-ID: <485899.patch.7f4bc50b5e0a@nixpkgs.nixlore.dev>
In-Reply-To: <485899@nixpkgs.nixlore.dev>
References: <485899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485899/commits/7f4bc50b5e0af6df22e9fab51203589333295fa5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dba7327b785106112c3d8d62d9eccfb5b190de53)
---
 pkgs/by-name/la/ladybird/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 3522f8176624..03f3d594b5e7 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -36,13 +36,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2026-01-27";
+  version = "0-unstable-2026-01-31";
 
   src = fetchFromGitHub {
     owner = "LadybirdBrowser";
     repo = "ladybird";
-    rev = "6b9797f480509b29afae4a88bc5931221ac7e7fe";
-    hash = "sha256-wqY7bG2Y5QNAeOMccvKbf8QFU7u6iRs2bGcDDe5K8cQ=";
+    rev = "ea855d2baff7087e86996d1c687427204b453cb5";
+    hash = "sha256-egLY8z+puxYADFLi5wOPpNCRKhQ35kid0JK7sX5+PTo=";
   };
 
   postPatch = ''

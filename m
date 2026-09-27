From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] multipart-parser-c: fix version
Date: Sun, 27 Sep 2026 00:43:36 +0000
Message-ID: <567299.patch.0fee43f07ffb@nixpkgs.nixlore.dev>
In-Reply-To: <567299@nixpkgs.nixlore.dev>
References: <567299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567299/commits/0fee43f07ffbd20cf4f3be1b6f80a458fa427c58
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multipart-parser-c/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/multipart-parser-c/package.nix b/pkgs/by-name/mu/multipart-parser-c/package.nix
index 482167366e09..d792536933f4 100644
--- a/pkgs/by-name/mu/multipart-parser-c/package.nix
+++ b/pkgs/by-name/mu/multipart-parser-c/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "multipart-parser-c";
-  version = "unstable-2015-12-14";
+  version = "0-unstable-2015-12-14";
 
   src = fetchFromGitHub {
     owner = "iafonov";

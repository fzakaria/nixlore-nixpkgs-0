From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librecad: 2.2.1.5 -> 2.2.1.6
Date: Sat, 17 Oct 2026 03:45:09 +0000
Message-ID: <575111.patch.f69ede75c2c7@nixpkgs.nixlore.dev>
In-Reply-To: <575111@nixpkgs.nixlore.dev>
References: <575111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575111/commits/f69ede75c2c7d5738c85fd3da83d2e9e791a195b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librecad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librecad/package.nix b/pkgs/by-name/li/librecad/package.nix
index ed22ad4e3583..1cce5d66dadc 100644
--- a/pkgs/by-name/li/librecad/package.nix
+++ b/pkgs/by-name/li/librecad/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "librecad";
-  version = "2.2.1.5";
+  version = "2.2.1.6";
 
   src = fetchFromGitHub {
     owner = "LibreCAD";
     repo = "LibreCAD";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p2/mwFQq5VWNXvS8KsfvxYZP4mtJT/eWmQ6K+M+6TLQ=";
+    hash = "sha256-84VHKXzGPTd5fZbtCjCXrnBbNOmFz9eSIUvnkDZKXFM=";
   };
 
   buildInputs = [

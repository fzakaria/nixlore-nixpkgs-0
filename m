From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxisf: 0.2.13 -> 0.2.14
Date: Thu, 22 Oct 2026 02:50:48 +0000
Message-ID: <577164.patch.ccfdccdd202c@nixpkgs.nixlore.dev>
In-Reply-To: <577164@nixpkgs.nixlore.dev>
References: <577164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577164/commits/ccfdccdd202c2e73d581585f4ea5c3bea0aef76a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxisf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxisf/package.nix b/pkgs/by-name/li/libxisf/package.nix
index cfcc2042edeb..ded74f5ca87b 100644
--- a/pkgs/by-name/li/libxisf/package.nix
+++ b/pkgs/by-name/li/libxisf/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxisf";
-  version = "0.2.13";
+  version = "0.2.14";
 
   src = fetchFromGitea {
     domain = "gitea.nouspiro.space";
     owner = "nou";
     repo = "libXISF";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vc42Jw7kBbQYu+/6jakxFnSuVkS8t6ZyYuSMLGMnEn4=";
+    hash = "sha256-t7QnXLJ2Btimjyq+KiYL1YGLllpCDilknX1xq4ka5YQ=";
   };
 
   patches = [

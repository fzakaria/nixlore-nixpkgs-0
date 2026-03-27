From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xfdesktop: 4.20.1 -> 4.20.2
Date: Fri, 27 Mar 2026 15:59:40 +0000
Message-ID: <504143.patch.ace5cea3ec9e@nixpkgs.nixlore.dev>
In-Reply-To: <504143@nixpkgs.nixlore.dev>
References: <504143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504143/commits/ace5cea3ec9eacd8a7e0908a2d5117120a669a8e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/xfdesktop/-/compare/xfdesktop-4.20.1...xfdesktop-4.20.2
---
 pkgs/by-name/xf/xfdesktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfdesktop/package.nix b/pkgs/by-name/xf/xfdesktop/package.nix
index 9c8e0e2793d1..562661952ccb 100644
--- a/pkgs/by-name/xf/xfdesktop/package.nix
+++ b/pkgs/by-name/xf/xfdesktop/package.nix
@@ -22,14 +22,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfdesktop";
-  version = "4.20.1";
+  version = "4.20.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "xfce";
     repo = "xfdesktop";
     tag = "xfdesktop-${finalAttrs.version}";
-    hash = "sha256-QBzsHXEdTGj8PlgB+L/TJjxAVksKqf+9KrRN3YaBf44=";
+    hash = "sha256-LOsfRB4QVb/r2+uHJf4KvRP9akihbhXq82uSp8I7zlI=";
   };
 
   nativeBuildInputs = [

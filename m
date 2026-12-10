From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] xfdesktop: 4.20.2 -> 4.20.3
Date: Thu, 10 Dec 2026 17:36:00 +0000
Message-ID: <600436.patch.9284d4694f89@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/9284d4694f899edfe9b29ac7bddca0008686a6cd
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfdesktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfdesktop/package.nix b/pkgs/by-name/xf/xfdesktop/package.nix
index 562661952ccb..e6a460ef9933 100644
--- a/pkgs/by-name/xf/xfdesktop/package.nix
+++ b/pkgs/by-name/xf/xfdesktop/package.nix
@@ -22,14 +22,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfdesktop";
-  version = "4.20.2";
+  version = "4.20.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "xfce";
     repo = "xfdesktop";
     tag = "xfdesktop-${finalAttrs.version}";
-    hash = "sha256-LOsfRB4QVb/r2+uHJf4KvRP9akihbhXq82uSp8I7zlI=";
+    hash = "sha256-J2EU52ae8SnnNDvkHzNbENsB0xgFNoUVmqcZa35mJHo=";
   };
 
   nativeBuildInputs = [

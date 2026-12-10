From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xfdesktop: 4.20.2 -> 4.20.3
Date: Thu, 10 Dec 2026 17:35:59 +0000
Message-ID: <600436.patch.b036f40adbc3@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/b036f40adbc3f57ac5ad6c5bc261e5887f9248c0
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210173559.sNxCQ4l2ZYTfcPtkzVg7fWBn1kaDOr4nVWW00Cf2cUY@z>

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

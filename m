From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arandr: 0.1.11 -> debian/0.1.11-1
Date: Mon, 01 Sep 2025 14:25:31 +0000
Message-ID: <439211.patch.8128d30aaeff@nixpkgs.nixlore.dev>
In-Reply-To: <439211@nixpkgs.nixlore.dev>
References: <439211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439211/commits/8128d30aaeff9e5d1569e1b8bcd663f4c4645669
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arandr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arandr/package.nix b/pkgs/by-name/ar/arandr/package.nix
index 363816540a5b..f56f5fc7dfb1 100644
--- a/pkgs/by-name/ar/arandr/package.nix
+++ b/pkgs/by-name/ar/arandr/package.nix
@@ -15,14 +15,14 @@ let
 in
 buildPythonApplication rec {
   pname = "arandr";
-  version = "0.1.11";
+  version = "debian/0.1.11-1";
   format = "setuptools";
 
   src = fetchFromGitLab {
     owner = "arandr";
     repo = "arandr";
     tag = version;
-    hash = "sha256-nQtfOKAnWKsy2DmvtRGJa4+Y9uGgX41BeHpd9m4d9YA=";
+    hash = "sha256-KAnTo3+0WTB1SzMCM8vDMPJhPw/fsT4msRETXwE21qA=";
   };
 
   # patch to set mtime=0 on setup.py

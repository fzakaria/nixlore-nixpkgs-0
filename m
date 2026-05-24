From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/85] xzar: add unsloth
Date: Sun, 24 May 2026 16:41:13 +0000
Message-ID: <523674.patch.d76ff9d6b093@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/d76ff9d6b093b2603c023b16b49a0bb57b3a9efd
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 xzar.sh                         | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4ecea237155..4a3a798ba554 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1045,6 +1045,8 @@ with pkgs;
 
   dehinter = with python3Packages; toPythonApplication dehinter;
 
+  unsloth = with python3Packages; toPythonApplication unsloth;
+  
   gamescope-wsi = callPackage ../by-name/ga/gamescope/package.nix {
     enableExecutable = false;
     enableWsi = true;
diff --git a/xzar.sh b/xzar.sh
index edec806ccc7a..6f1ec253fa7b 100644
--- a/xzar.sh
+++ b/xzar.sh
@@ -32,3 +32,5 @@ if [ "$(uname)" != "Darwin" ]; then
 fi
 build lmstudio
 upload lmstudio
+build unsloth
+upload unsloth

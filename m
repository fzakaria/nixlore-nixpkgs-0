From: "Perry Huang" <perry.huang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add perryh
Date: Tue, 15 Sep 2026 20:11:26 +0000
Message-ID: <563685.patch.6d81309c5eb7@nixpkgs.nixlore.dev>
In-Reply-To: <563685@nixpkgs.nixlore.dev>
References: <563685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563685/commits/6d81309c5eb7a7c2b18261bcd79cae6c11b906f0
X-GitHub-Login: perryh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Hermes Agent (AI agent), model qwen3.8-27b
---
 maintainers/maintainer-list.nix   | 6 ++++++
 pkgs/by-name/zc/zcode/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5c17b66eb4a4..df0cc67908a5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22563,6 +22563,12 @@
     githubId = 13556996;
     name = "permahorse";
   };
+  perryh = {
+    email = "perry.huang@gmail.com";
+    github = "perryh";
+    githubId = 997236;
+    name = "Perry Huang";
+  };
   perstark = {
     email = "perstark.se@gmail.com";
     github = "perstarkse";
diff --git a/pkgs/by-name/zc/zcode/package.nix b/pkgs/by-name/zc/zcode/package.nix
index 995827df2925..05c06e16e984 100644
--- a/pkgs/by-name/zc/zcode/package.nix
+++ b/pkgs/by-name/zc/zcode/package.nix
@@ -50,7 +50,7 @@ appimageTools.wrapAppImage {
     license = licenses.unfree;
     sourceProvenance = [ sourceTypes.binaryNativeCode ];
     platforms = [ "x86_64-linux" "aarch64-linux" ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ perryh ];
     mainProgram = pname;
   };
 }

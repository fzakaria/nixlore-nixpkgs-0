From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cef-binary: 142.0.10 -> 146.0.9
Date: Sun, 26 Oct 2025 19:25:26 +0000
Message-ID: <455980.patch.c250e36c5688@nixpkgs.nixlore.dev>
In-Reply-To: <455980@nixpkgs.nixlore.dev>
References: <455980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455980/commits/c250e36c5688468acf596e95c3e90959350b0734
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cef-binary/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 4a0872d16a22..74256eb247f9 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -29,13 +29,13 @@
   libx11,
   libxshmfence,
   libxcb,
-  version ? "142.0.10",
-  gitRevision ? "29548e2",
-  chromiumVersion ? "142.0.7444.135",
+  version ? "146.0.9",
+  gitRevision ? "3ca6a87",
+  chromiumVersion ? "146.0.7680.165",
   buildType ? "Release",
   srcHashes ? {
-    aarch64-linux = "sha256-wUCXk5Nqgzu0q0PvV8a2AKF3h4YxxTeaP2yVecrf0j8=";
-    x86_64-linux = "sha256-pFMHjj4MktjnX3g03sgLqgai4X/lF29Phmduf7a+KfM=";
+    aarch64-linux = "sha256-Yc3XuesuQKbcoOqK+Dy6yAMFeoOMCv+yyp4j6rGcodI=";
+    x86_64-linux = "sha256-vwr7dg6jw/1bn0D+r0a34+5f7iRhLbi5RjUt8Mj6oBs=";
   },
 }:
 

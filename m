From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] meson: use ninjaMinimal
Date: Tue, 03 Nov 2026 16:16:42 +0000
Message-ID: <582736.patch.3791931e4f1a@nixpkgs.nixlore.dev>
In-Reply-To: <582736@nixpkgs.nixlore.dev>
References: <582736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582736/commits/3791931e4f1ab40edf39a554e8d26f5d0502fd4f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index f472a97583b4..e597ee85b22c 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -6,7 +6,7 @@
   coreutils,
   libblocksruntime,
   llvmPackages,
-  ninja,
+  ninjaMinimal,
   pkg-config,
   python3,
   replaceVars,
@@ -98,7 +98,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   };
 
   nativeCheckInputs = [
-    ninja
+    ninjaMinimal
     pkg-config
     writableTmpDirAsHomeHook
   ]

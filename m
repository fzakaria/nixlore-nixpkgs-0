From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dput-ng: 1.46 -> 1.48
Date: Sat, 31 Oct 2026 07:56:44 +0000
Message-ID: <581293.patch.9b84851d7f09@nixpkgs.nixlore.dev>
In-Reply-To: <581293@nixpkgs.nixlore.dev>
References: <581293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581293/commits/9b84851d7f09af65d707869ef7ed91e0ae6504e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dput-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dp/dput-ng/package.nix b/pkgs/by-name/dp/dput-ng/package.nix
index 556a10eec404..7913b31915e0 100644
--- a/pkgs/by-name/dp/dput-ng/package.nix
+++ b/pkgs/by-name/dp/dput-ng/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 let
-  version = "1.46";
+  version = "1.48";
 in
 python3.pkgs.buildPythonApplication {
   pname = "dput-ng";
@@ -17,7 +17,7 @@ python3.pkgs.buildPythonApplication {
     owner = "debian";
     repo = "dput-ng";
     tag = "debian/${version}";
-    hash = "sha256-7A9crJpdQKj8TlSfIQ41PxtR6hcIdGo2sIaQnXGiXvg=";
+    hash = "sha256-YQPTtvUClw4bKsWrhzuaBQUz+pPVCmfgd/Ax0AMlAww=";
   };
 
   postPatch = ''

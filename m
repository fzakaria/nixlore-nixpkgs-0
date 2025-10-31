From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/64] python3Packages.clx-sdk-xms: fix version
Date: Fri, 31 Oct 2025 22:51:08 +0000
Message-ID: <457380.patch.ef40dbe1f72d@nixpkgs.nixlore.dev>
In-Reply-To: <457380@nixpkgs.nixlore.dev>
References: <457380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457380/commits/ef40dbe1f72d10872efc37413a47b7322d5b7f03
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clx-sdk-xms/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/clx-sdk-xms/default.nix b/pkgs/development/python-modules/clx-sdk-xms/default.nix
index dd5a56dfbca0..b2dcaa54c0d0 100644
--- a/pkgs/development/python-modules/clx-sdk-xms/default.nix
+++ b/pkgs/development/python-modules/clx-sdk-xms/default.nix
@@ -10,12 +10,13 @@
 
 buildPythonPackage {
   pname = "clx-sdk-xms";
-  version = "0-unstable-2017-01-23";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "clxcommunications";
     repo = "sdk-xms-python";
+    # https://github.com/clxcommunications/sdk-xms-python/issues/4
     rev = "8d629cd7bcaf91eaafee265a825e3c52191f1425";
     hash = "sha256-qMR9OT+QAKZGwDuoZVAtfKD3PQB7rEU/iTRjgACVGBs=";
   };

From: "Silvio Ankermann" <silvio.ankermann@cloudandheat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yaookctl: 0-unstable-2026-07-16 -> 0-unstable-2026-08-14
Date: Thu, 20 Aug 2026 11:25:20 +0000
Message-ID: <554666.patch.f2dc39e56450@nixpkgs.nixlore.dev>
In-Reply-To: <554666@nixpkgs.nixlore.dev>
References: <554666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554666/commits/f2dc39e564501558aa903ed50360e5e9ccd46d8c
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaookctl/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaookctl/package.nix b/pkgs/by-name/ya/yaookctl/package.nix
index a603a492553e..969b530dd335 100644
--- a/pkgs/by-name/ya/yaookctl/package.nix
+++ b/pkgs/by-name/ya/yaookctl/package.nix
@@ -6,13 +6,13 @@
 }:
 python3.pkgs.buildPythonApplication {
   pname = "yaookctl";
-  version = "0-unstable-2026-07-16";
+  version = "0-unstable-2026-08-14";
 
   src = fetchFromGitLab {
     owner = "yaook";
     repo = "yaookctl";
-    rev = "2082bdb4da0f927372e2c7fdb3c27bc9970e0747";
-    hash = "sha256-/SXBwHO3Tf3YaefgFrvH0oc6+mYHjE9RySt7vLQuoiQ=";
+    rev = "fe2319291ce129fd8001fdc404e825ab001cfe90";
+    hash = "sha256-nWRtQcBIQWMa5zt83tmCfB96LV2w6ueTD1ruALPOXk0=";
   };
 
   __structuredAttrs = true;
@@ -27,6 +27,7 @@ python3.pkgs.buildPythonApplication {
     click
     click-option-group
     kubernetes-asyncio
+    minio
     prettytable
     typing-extensions
   ];

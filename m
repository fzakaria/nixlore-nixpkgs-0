From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] search-vulns: 1.2.7 -> 1.2.8
Date: Fri, 04 Dec 2026 05:23:58 +0000
Message-ID: <597347.patch.6d5ba2cdca49@nixpkgs.nixlore.dev>
In-Reply-To: <597347@nixpkgs.nixlore.dev>
References: <597347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597347/commits/6d5ba2cdca493e7141e5f4e99e207d5e02a72d7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/search-vulns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/search-vulns/package.nix b/pkgs/by-name/se/search-vulns/package.nix
index 7a59a4f5c27a..1cea9950cbdf 100644
--- a/pkgs/by-name/se/search-vulns/package.nix
+++ b/pkgs/by-name/se/search-vulns/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "search-vulns";
-  version = "1.2.7";
+  version = "1.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ra1nb0rn";
     repo = "search_vulns";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WEwVMJFnPUB+8HJTdXI911KsIkicyK9nGS3+J8Y3wls=";
+    hash = "sha256-XeOjp8o8T9jV2NOL+ehKZ06gHvV6BvRuwcQRkWViky8=";
     fetchSubmodules = true;
   };
 

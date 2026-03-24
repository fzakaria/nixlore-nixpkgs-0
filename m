From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudgoat: 2.4.0 -> 2.5.0
Date: Tue, 24 Mar 2026 17:10:45 +0000
Message-ID: <503102.patch.5fd7a10582b2@nixpkgs.nixlore.dev>
In-Reply-To: <503102@nixpkgs.nixlore.dev>
References: <503102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503102/commits/5fd7a10582b23b414f10f1e18b8cf3af9c183c11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudgoat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloudgoat/package.nix b/pkgs/by-name/cl/cloudgoat/package.nix
index 00127c5d0b75..339b099388ec 100644
--- a/pkgs/by-name/cl/cloudgoat/package.nix
+++ b/pkgs/by-name/cl/cloudgoat/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "cloudgoat";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RhinoSecurityLabs";
     repo = "cloudgoat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y41Q6mVt0XY8nZnRGTXdc0HaQapd55FUe8mhwU0NKrM=";
+    hash = "sha256-36GgGni4Zds4wZ8PQbrDD7SXwkKYQfcUi7Z//5j9NWU=";
   };
 
   build-system = with python3.pkgs; [ poetry-core ];

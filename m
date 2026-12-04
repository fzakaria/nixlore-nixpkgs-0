From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stalwart_1.webui: 2.1.2 -> 2.1.3
Date: Fri, 04 Dec 2026 22:36:01 +0000
Message-ID: <597705.patch.220d26cf20b6@nixpkgs.nixlore.dev>
In-Reply-To: <597705@nixpkgs.nixlore.dev>
References: <597705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597705/commits/220d26cf20b6340999ff494a25dcb193bd6128b8
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/stalwartlabs/webui/releases/tag/v2.1.3
* diff: https://github.com/stalwartlabs/webui/compare/v2.1.2...v2.1.3
---
 pkgs/by-name/st/stalwart_1/webui.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1/webui.nix b/pkgs/by-name/st/stalwart_1/webui.nix
index b332d777d5a7..8339dfefbc3a 100644
--- a/pkgs/by-name/st/stalwart_1/webui.nix
+++ b/pkgs/by-name/st/stalwart_1/webui.nix
@@ -8,16 +8,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "webui";
-  version = "2.1.2";
+  version = "2.1.3";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "webui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/vsRBPPOMVkmAnR410OqBHcT7E9b33Q65aqyf+qr34E=";
+    hash = "sha256-+G+wpbdR9knmJAiK/fM0cgyW+hln7Zw7TZfVnugmfJ0=";
   };
 
-  npmDepsHash = "sha256-Xu2H0isueMvLcEAYakmLvR9mef36La+gNaNyafQimrE=";
+  npmDepsHash = "sha256-GRWQDcd/5t5oUasnDTaEQ7KMSKZVfcS9mRa4EDc0uAY=";
   __structuredAttrs = true;
 
   env = {

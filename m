From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqldef: 3.11.27 -> 3.11.29
Date: Thu, 05 Nov 2026 09:21:38 +0000
Message-ID: <583534.patch.12591781dd3c@nixpkgs.nixlore.dev>
In-Reply-To: <583534@nixpkgs.nixlore.dev>
References: <583534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583534/commits/12591781dd3cf7551def4f461bae689ff5d6a74b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqldef/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqldef/package.nix b/pkgs/by-name/sq/sqldef/package.nix
index 9adf91eb0302..20de510ca5c7 100644
--- a/pkgs/by-name/sq/sqldef/package.nix
+++ b/pkgs/by-name/sq/sqldef/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "sqldef";
-  version = "3.11.27";
+  version = "3.11.29";
 
   src = fetchFromGitHub {
     owner = "sqldef";
     repo = "sqldef";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-VZtmbtrLzsH1mSNSoscQpwqRR1E3Aqa5nZW9nExtD8Y=";
+    hash = "sha256-vgAVU0wKhkSsvoS+E+HFi7lE4B98u7gcQbeHl8TMTFY=";
   };
 
   proxyVendor = true;

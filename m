From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernix: 1.0.0 -> 1.1.0
Date: Thu, 10 Dec 2026 18:41:14 +0000
Message-ID: <600455.patch.df6a56cb3d1d@nixpkgs.nixlore.dev>
In-Reply-To: <600455@nixpkgs.nixlore.dev>
References: <600455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600455/commits/df6a56cb3d1dac16636e58326e2003865a5cd545
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubernix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubernix/package.nix b/pkgs/by-name/ku/kubernix/package.nix
index 0ca410fd6ef2..b6075cd4df14 100644
--- a/pkgs/by-name/ku/kubernix/package.nix
+++ b/pkgs/by-name/ku/kubernix/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kubernix";
-  version = "1.0.0";
+  version = "1.1.0";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "saschagrunert";
     repo = "kubernix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-guXoQ09tZ/qOEQomlIODED2f01DDFSQyyDNl7vLzahI=";
+    hash = "sha256-bA1cxeI68NTnEaiaEu1QfyEBf4mDxJoeaI4uMmNRdn0=";
   };
 
-  cargoHash = "sha256-AYWbXxCdtkKePmHTj6MkbLMsW060eB5Ym/o1Hus4FDw=";
+  cargoHash = "sha256-VqZho8cboaKQ7CQqnl0NZuKa0BOkpCJbUoMn8U0F/AI=";
 
   # Tests require network access
   doCheck = false;

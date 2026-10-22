From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaookctl: 0-unstable-2026-08-14 -> 0-unstable-2026-10-08
Date: Thu, 22 Oct 2026 00:33:42 +0000
Message-ID: <577140.patch.9c09774bb485@nixpkgs.nixlore.dev>
In-Reply-To: <577140@nixpkgs.nixlore.dev>
References: <577140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577140/commits/9c09774bb485b7a232269628a609fcbb71fd4dd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaookctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaookctl/package.nix b/pkgs/by-name/ya/yaookctl/package.nix
index 969b530dd335..0f7b8736645f 100644
--- a/pkgs/by-name/ya/yaookctl/package.nix
+++ b/pkgs/by-name/ya/yaookctl/package.nix
@@ -6,13 +6,13 @@
 }:
 python3.pkgs.buildPythonApplication {
   pname = "yaookctl";
-  version = "0-unstable-2026-08-14";
+  version = "0-unstable-2026-10-08";
 
   src = fetchFromGitLab {
     owner = "yaook";
     repo = "yaookctl";
-    rev = "fe2319291ce129fd8001fdc404e825ab001cfe90";
-    hash = "sha256-nWRtQcBIQWMa5zt83tmCfB96LV2w6ueTD1ruALPOXk0=";
+    rev = "e859efaeb2168edd10b3ebf4895b47c475cd09f5";
+    hash = "sha256-417m1kW9vSmEiFAl4R0aXdTktpIgm+iA85na9r3uZtE=";
   };
 
   __structuredAttrs = true;

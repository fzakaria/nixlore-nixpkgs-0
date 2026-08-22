From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-backend: 0.2.2 -> 0.2.3
Date: Sat, 22 Aug 2026 19:01:54 +0000
Message-ID: <555477.patch.3a005dde2941@nixpkgs.nixlore.dev>
In-Reply-To: <555477@nixpkgs.nixlore.dev>
References: <555477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555477/commits/3a005dde29414ea42f0678c63867b3440106e00c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform-backend/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terraform-backend/package.nix b/pkgs/by-name/te/terraform-backend/package.nix
index a899da3fe56c..fea44a984712 100644
--- a/pkgs/by-name/te/terraform-backend/package.nix
+++ b/pkgs/by-name/te/terraform-backend/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "terraform-backend";
-  version = "0.2.2";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "nimbolus";
     repo = "terraform-backend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JRIX1el61/E+7djbK8tTzrFMgI0ugMsj7Ydj9UE2s+E=";
+    hash = "sha256-J1HcCXSN4swxqCo38sREPDfc2fUiB25lxSVFjipFGwk=";
   };
 
   vendorHash = "sha256-2krZ1JVioWiVuAGflMzw0W0wITpHTMu8j1Kio+uCkvM=";

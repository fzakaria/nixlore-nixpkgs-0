From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sof-tools: 2.15 -> 2.15.1
Date: Sat, 17 Oct 2026 11:17:34 +0000
Message-ID: <575215.patch.ee79c8d1c449@nixpkgs.nixlore.dev>
In-Reply-To: <575215@nixpkgs.nixlore.dev>
References: <575215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575215/commits/ee79c8d1c449fae6d70020617c119246c3a11e06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sof-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sof-tools/package.nix b/pkgs/by-name/so/sof-tools/package.nix
index e13f1005c9aa..c118141b92f1 100644
--- a/pkgs/by-name/so/sof-tools/package.nix
+++ b/pkgs/by-name/so/sof-tools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sof-tools";
-  version = "2.15";
+  version = "2.15.1";
 
   src = fetchFromGitHub {
     owner = "thesofproject";
     repo = "sof";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RiprZUYwDFjHmnQAItRxqYPqAdt0G91dl2xNLCeKAkQ=";
+    hash = "sha256-hvwuqbeT4kbmBNVAQ+ij6rPmxS1Cp5Xv733h4oXeF20=";
   };
 
   postPatch = ''

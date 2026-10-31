From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggshield: 1.56.0 -> 1.56.1
Date: Sat, 31 Oct 2026 07:41:13 +0000
Message-ID: <581290.patch.c31844999d04@nixpkgs.nixlore.dev>
In-Reply-To: <581290@nixpkgs.nixlore.dev>
References: <581290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581290/commits/c31844999d04a415ebc807b3aae0e67c15642b1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggshield/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gg/ggshield/package.nix b/pkgs/by-name/gg/ggshield/package.nix
index f82ff2f16394..fc32aa663aed 100644
--- a/pkgs/by-name/gg/ggshield/package.nix
+++ b/pkgs/by-name/gg/ggshield/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "ggshield";
-  version = "1.56.0";
+  version = "1.56.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GitGuardian";
     repo = "ggshield";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jkrhV1skdS56+L5OPbWvTFuPvhi90l0FZc0w3rvZnBo=";
+    hash = "sha256-ytFRk86W34fhhJVgpbBF6Sbc6mTw0OmWjwBVpZIr6RQ=";
   };
 
   postPatch = ''

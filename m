From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gyb: 1.95 -> 1.97
Date: Thu, 01 Oct 2026 23:32:46 +0000
Message-ID: <569230.patch.15079bf25d8e@nixpkgs.nixlore.dev>
In-Reply-To: <569230@nixpkgs.nixlore.dev>
References: <569230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569230/commits/15079bf25d8e61687ec5a412c56f4b8046f5150c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gy/gyb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gy/gyb/package.nix b/pkgs/by-name/gy/gyb/package.nix
index ef9566f7f151..67ca4d06c477 100644
--- a/pkgs/by-name/gy/gyb/package.nix
+++ b/pkgs/by-name/gy/gyb/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "gyb";
-  version = "1.95";
+  version = "1.97";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "GAM-team";
     repo = "got-your-back";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WCM+8Qvu8EF5gC5BSEbkqcyITIiHELFp1RP+Oko4MRE=";
+    hash = "sha256-//j1omBZ2m7tVwjSjCZL/waTjZoCbHZ70dIidm+M6Y0=";
   };
 
   dependencies = with python3.pkgs; [

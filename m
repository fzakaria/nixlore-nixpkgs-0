From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] healthchecks: 4.4 -> 5.0.1
Date: Mon, 26 Oct 2026 06:09:12 +0000
Message-ID: <579098.patch.d2b2d65686e3@nixpkgs.nixlore.dev>
In-Reply-To: <579098@nixpkgs.nixlore.dev>
References: <579098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579098/commits/d2b2d65686e3bc0b7ca09a70212a2983ffee8689
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/healthchecks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/healthchecks/package.nix b/pkgs/by-name/he/healthchecks/package.nix
index 3b0b0b8342e4..f0695d7ddaa4 100644
--- a/pkgs/by-name/he/healthchecks/package.nix
+++ b/pkgs/by-name/he/healthchecks/package.nix
@@ -15,14 +15,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "healthchecks";
-  version = "4.4";
+  version = "5.0.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "healthchecks";
     repo = "healthchecks";
     tag = "v${version}";
-    sha256 = "sha256-4TG6K52sY2Cqu8K+9Gg2Zh1lL0tWQY9B+jKdDf1Vg+0=";
+    sha256 = "sha256-WZz1o1Y0/eHdA3deQvtu/QIfhEomjxnpNiNq7i3dF8k=";
   };
 
   propagatedBuildInputs = with py.pkgs; [

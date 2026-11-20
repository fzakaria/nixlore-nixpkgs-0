From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stratis-cli: 3.9.2 -> 3.9.3
Date: Fri, 20 Nov 2026 18:09:07 +0000
Message-ID: <590941.patch.bb0fb05ede9a@nixpkgs.nixlore.dev>
In-Reply-To: <590941@nixpkgs.nixlore.dev>
References: <590941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590941/commits/bb0fb05ede9a9361df7bf33f002c512df49c027d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stratis-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stratis-cli/package.nix b/pkgs/by-name/st/stratis-cli/package.nix
index d25d9857a053..30bc06b551ef 100644
--- a/pkgs/by-name/st/stratis-cli/package.nix
+++ b/pkgs/by-name/st/stratis-cli/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "stratis-cli";
-  version = "3.9.2";
+  version = "3.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stratis-storage";
     repo = "stratis-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OxqzJO8iNdqx3IP00DIO40WmTsg8CV4kRemDoT4IIJA=";
+    hash = "sha256-ZvEjU93h35R6+oDZhQaHfkWrR6d/zVxRcjC33cnbkJI=";
   };
 
   build-system = with python3Packages; [

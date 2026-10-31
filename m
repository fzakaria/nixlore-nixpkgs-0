From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwhoisd: 0.1.2 -> 0.2.0
Date: Sat, 31 Oct 2026 07:11:43 +0000
Message-ID: <581286.patch.8999bf5b55c5@nixpkgs.nixlore.dev>
In-Reply-To: <581286@nixpkgs.nixlore.dev>
References: <581286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581286/commits/8999bf5b55c575e9cbe520bce101d342e942b786
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uw/uwhoisd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uw/uwhoisd/package.nix b/pkgs/by-name/uw/uwhoisd/package.nix
index f7944aa6d4eb..2e30488d385e 100644
--- a/pkgs/by-name/uw/uwhoisd/package.nix
+++ b/pkgs/by-name/uw/uwhoisd/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "uwhoisd";
-  version = "0.1.2";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kgaughan";
     repo = "uwhoisd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Em+SkQ/olmKGntwOG+CUe3x1ZIIH8grOBVxY/a3eVGI=";
+    hash = "sha256-fYcuwypxG1woupKcttiYBjf5FWAziQWXMaSGFLdlOKM=";
   };
 
   build-system = with python3.pkgs; [

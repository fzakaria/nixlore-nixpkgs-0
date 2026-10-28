From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jffi: 1.4.1 -> 1.4.4
Date: Wed, 28 Oct 2026 14:38:52 +0000
Message-ID: <580079.patch.4d68e60f4f6b@nixpkgs.nixlore.dev>
In-Reply-To: <580079@nixpkgs.nixlore.dev>
References: <580079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580079/commits/4d68e60f4f6b99f02d88af75da44f14202a78895
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jffi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jf/jffi/package.nix b/pkgs/by-name/jf/jffi/package.nix
index dc020375ee2e..3668319c56f1 100644
--- a/pkgs/by-name/jf/jffi/package.nix
+++ b/pkgs/by-name/jf/jffi/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jffi";
-  version = "1.4.1";
+  version = "1.4.4";
 
   src = fetchFromGitHub {
     owner = "jnr";
     repo = "jffi";
     rev = "jffi-${finalAttrs.version}";
-    hash = "sha256-KprkeSMHW/g5IoRnkNaSpBi5sPiBcRcyct+Z0zPWVGU=";
+    hash = "sha256-x8g9o2OHZCIWxsCE7jdF5JRdkpaGh3kBRscxGYGoyYA=";
   };
 
   nativeBuildInputs = [

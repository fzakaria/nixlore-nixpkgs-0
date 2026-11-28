From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioslimproto: 3.6.2 -> 3.6.10
Date: Sat, 28 Nov 2026 20:21:31 +0000
Message-ID: <594699.patch.099e43c8def3@nixpkgs.nixlore.dev>
In-Reply-To: <594699@nixpkgs.nixlore.dev>
References: <594699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594699/commits/099e43c8def37db42010a50cd22f4a2373feebc3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioslimproto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioslimproto/default.nix b/pkgs/development/python-modules/aioslimproto/default.nix
index 2beb4e8d5f9f..45029cd20d7c 100644
--- a/pkgs/development/python-modules/aioslimproto/default.nix
+++ b/pkgs/development/python-modules/aioslimproto/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioslimproto";
-  version = "3.6.2";
+  version = "3.6.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "aioslimproto";
     tag = finalAttrs.version;
-    hash = "sha256-2los1xXJpVVEX/jutr46CSlRstioSOCcgchIcGSK2NI=";
+    hash = "sha256-zFWof5F5q25ABMV3JjYeBNTLYIuUnPLAdWM5kxf8fOI=";
   };
 
   nativeBuildInputs = [

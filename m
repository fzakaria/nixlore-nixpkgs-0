From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.autologging: fix homepage, add changelog
Date: Wed, 03 Jun 2026 15:01:36 +0000
Message-ID: <527611.patch.f3444495abae@nixpkgs.nixlore.dev>
In-Reply-To: <527611@nixpkgs.nixlore.dev>
References: <527611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527611/commits/f3444495abaef46903b56a83968f2278cf990906
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autologging/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/autologging/default.nix b/pkgs/development/python-modules/autologging/default.nix
index 9adf04d579c8..435eb2cabe41 100644
--- a/pkgs/development/python-modules/autologging/default.nix
+++ b/pkgs/development/python-modules/autologging/default.nix
@@ -20,8 +20,9 @@ buildPythonPackage (finalAttrs: {
   build-system = [ setuptools ];
 
   meta = {
-    homepage = "https://ninthtest.info/python-autologging/";
     description = "Easier logging and tracing for Python classes";
+    homepage = "https://github.com/mzipay/Autologging";
+    changelog = "https://github.com/mzipay/Autologging/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ twey ];
   };

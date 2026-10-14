From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.knx-telegram-store: 0.14.0 -> 0.15.1
Date: Wed, 14 Oct 2026 16:55:40 +0000
Message-ID: <574066.patch.68d25b0b3508@nixpkgs.nixlore.dev>
In-Reply-To: <574066@nixpkgs.nixlore.dev>
References: <574066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574066/commits/68d25b0b3508d7c9be90223bedf843feea5ed2b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/knx-telegram-store/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/knx-telegram-store/default.nix b/pkgs/development/python-modules/knx-telegram-store/default.nix
index 57b1532c72bc..4734fe17d8e0 100644
--- a/pkgs/development/python-modules/knx-telegram-store/default.nix
+++ b/pkgs/development/python-modules/knx-telegram-store/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "knx-telegram-store";
-  version = "0.14.0";
+  version = "0.15.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "XKNX";
     repo = "knx-telegram-store";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1IXoFZ2owTTmV9WEhS8ss5s049ciV4tsnJUHtVQN51c=";
+    hash = "sha256-dxghfUDTCVr46K+G+2wzX+RMxcMej3bZNoRVfUibp1E=";
   };
 
   patches = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hatch-gettext: 1.1.3 -> 1.1.5
Date: Thu, 03 Dec 2026 06:51:31 +0000
Message-ID: <596929.patch.711a7516b938@nixpkgs.nixlore.dev>
In-Reply-To: <596929@nixpkgs.nixlore.dev>
References: <596929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596929/commits/711a7516b938ba4563ac487d5a843266d24272a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatch-gettext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatch-gettext/default.nix b/pkgs/development/python-modules/hatch-gettext/default.nix
index c6bcc637ed09..4507251ecfb6 100644
--- a/pkgs/development/python-modules/hatch-gettext/default.nix
+++ b/pkgs/development/python-modules/hatch-gettext/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hatch-gettext";
-  version = "1.1.3";
+  version = "1.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "damonlynch";
     repo = "hatch-gettext";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IhUvKhIKZQu0n44SIs5RSoZznvFrJJXL7dpxMNINZsA=";
+    hash = "sha256-PbrODsdkW24PNL+gZzGCAE2uEYjdToa9X3t9nW43EuQ=";
   };
 
   build-system = [

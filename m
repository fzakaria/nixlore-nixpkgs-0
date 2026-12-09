From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quark-engine: 26.11.1 -> 26.12.1
Date: Wed, 09 Dec 2026 09:10:42 +0000
Message-ID: <599755.patch.e0ac2f80c316@nixpkgs.nixlore.dev>
In-Reply-To: <599755@nixpkgs.nixlore.dev>
References: <599755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599755/commits/e0ac2f80c316424a51df8a447291b3f5d5ff910f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quark-engine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quark-engine/package.nix b/pkgs/by-name/qu/quark-engine/package.nix
index 4afc10571d54..75f549edcceb 100644
--- a/pkgs/by-name/qu/quark-engine/package.nix
+++ b/pkgs/by-name/qu/quark-engine/package.nix
@@ -16,14 +16,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "quark-engine";
-  version = "26.11.1";
+  version = "26.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ev-flow";
     repo = "quark-engine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EtTlhRQf+aLG0odF4/+l8vd8vzL/GP+ltIA8aMPPL9c=";
+    hash = "sha256-edIfo+5r0itcBhTFZgsJiV36CbB1rRnMaSjJdHQ/syw=";
   };
 
   pythonRelaxDeps = [

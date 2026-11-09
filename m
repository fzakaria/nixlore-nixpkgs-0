From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiospinel: 1.2.0 -> 1.3.0
Date: Mon, 09 Nov 2026 19:43:22 +0000
Message-ID: <585662.patch.0a96a8ff01e2@nixpkgs.nixlore.dev>
In-Reply-To: <585662@nixpkgs.nixlore.dev>
References: <585662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585662/commits/0a96a8ff01e2d825faf6625f3b5676cdd64a79e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiospinel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiospinel/default.nix b/pkgs/development/python-modules/aiospinel/default.nix
index 11d1f7b7d2f2..d5632164f9a7 100644
--- a/pkgs/development/python-modules/aiospinel/default.nix
+++ b/pkgs/development/python-modules/aiospinel/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiospinel";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aiospinel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AMIrm9AGFjRSDwJtDXcOH9HIBFiqszjjNma+egRa5Tw=";
+    hash = "sha256-l3RHQVpKJwMRRcC3+NUS650lEv1+gnLfrxjkeToa/I0=";
   };
 
   build-system = [

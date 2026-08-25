From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s-tui: 1.4.0 -> 1.5.0
Date: Tue, 25 Aug 2026 03:56:23 +0000
Message-ID: <556302.patch.ca9c5ddfbf32@nixpkgs.nixlore.dev>
In-Reply-To: <556302@nixpkgs.nixlore.dev>
References: <556302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556302/commits/ca9c5ddfbf32a13f7ef6845034c6a2059eae9092
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s-/s-tui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s-/s-tui/package.nix b/pkgs/by-name/s-/s-tui/package.nix
index 4051f108395e..24418a55d316 100644
--- a/pkgs/by-name/s-/s-tui/package.nix
+++ b/pkgs/by-name/s-/s-tui/package.nix
@@ -11,7 +11,7 @@
 
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "s-tui";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   build-system = with python3Packages; [ setuptools ];
@@ -20,7 +20,7 @@ python3Packages.buildPythonPackage (finalAttrs: {
     owner = "amanusk";
     repo = "s-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PDDT37W0x7VJ6OnkbwvPXttphD+vHDul0zmA3VY/Sao=";
+    hash = "sha256-mxYnmGPW6kPmhROda2k7L9oGt05tPdIPeX6JYeDjKJs=";
   };
 
   dependencies = [

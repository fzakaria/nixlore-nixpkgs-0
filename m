From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kapitano: 1.1.2 -> 1.1.5
Date: Sun, 24 Aug 2025 09:56:22 +0000
Message-ID: <436419.patch.5327b31c713d@nixpkgs.nixlore.dev>
In-Reply-To: <436419@nixpkgs.nixlore.dev>
References: <436419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436419/commits/5327b31c713da2e062defd9bc3fd45ac4ea713f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kapitano/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kapitano/package.nix b/pkgs/by-name/ka/kapitano/package.nix
index a44ecf34a681..6dbcfe1e8643 100644
--- a/pkgs/by-name/ka/kapitano/package.nix
+++ b/pkgs/by-name/ka/kapitano/package.nix
@@ -18,7 +18,7 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "kapitano";
-  version = "1.1.2";
+  version = "1.1.5";
   pyproject = false;
 
   src = fetchFromGitea {
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication rec {
     owner = "zynequ";
     repo = "Kapitano";
     tag = version;
-    hash = "sha256-914M0VRyuzDiITUT5sjt9vNaqshn4skz/FWWMxgPTdc=";
+    hash = "sha256-eX35ZR2O56NwoFnqGNZi2lNUpoBvaYZqFh69dQ+Eng0=";
     fetchLFS = true;
   };
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buku: 5.1 -> 5.1.1
Date: Sun, 15 Feb 2026 05:08:16 +0000
Message-ID: <490572.patch.81090dd41454@nixpkgs.nixlore.dev>
In-Reply-To: <490572@nixpkgs.nixlore.dev>
References: <490572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490572/commits/81090dd4145439278d3735cbfff899c433cf18ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buku/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buku/package.nix b/pkgs/by-name/bu/buku/package.nix
index 465458ddce36..3f91fcb4f5d3 100644
--- a/pkgs/by-name/bu/buku/package.nix
+++ b/pkgs/by-name/bu/buku/package.nix
@@ -23,7 +23,7 @@ let
 in
 with python3.pkgs;
 buildPythonApplication (finalAttrs: {
-  version = "5.1";
+  version = "5.1.1";
   pname = "buku";
   pyproject = true;
 
@@ -31,7 +31,7 @@ buildPythonApplication (finalAttrs: {
     owner = "jarun";
     repo = "buku";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-7ezAhKqykTpnfyK4+BLr/7+GBH720GxnEnkoJ/AIL08=";
+    sha256 = "sha256-7dxe1GUdBDP/mNfYKkJzKNTgzXLfVQxp4REEkFIh4Bs=";
   };
 
   nativeBuildInputs = [

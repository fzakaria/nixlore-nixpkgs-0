From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edl: 3.52.1-unstable-2025-06-08 -> 3.52.1-unstable-2025-07-28
Date: Mon, 21 Jul 2025 08:59:33 +0000
Message-ID: <427096.patch.16e3556f2211@nixpkgs.nixlore.dev>
In-Reply-To: <427096@nixpkgs.nixlore.dev>
References: <427096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427096/commits/16e3556f2211629189cdb507cf7de44e1aee86c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edl/package.nix b/pkgs/by-name/ed/edl/package.nix
index bc48ce108c4c..b3c532d4564a 100644
--- a/pkgs/by-name/ed/edl/package.nix
+++ b/pkgs/by-name/ed/edl/package.nix
@@ -8,15 +8,15 @@
 
 python3Packages.buildPythonPackage {
   pname = "edl";
-  version = "3.52.1-unstable-2025-06-08";
+  version = "3.52.1-unstable-2025-07-28";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "bkerler";
     repo = "edl";
-    rev = "bc1534496c83571b199b30b64774abc495744418";
+    rev = "a474b79f6456123e4ff30ce0c5f0d362c2c283ba";
     fetchSubmodules = true;
-    hash = "sha256-aWNYTWbCHFhPBVH2tEfEdW3n35OKoQ2DPxnUDcSghWM=";
+    hash = "sha256-wTd+P0xLTffKAwepUmT2nSQ9R34OkB7ENgbwpysAlRE=";
   };
 
   propagatedBuildInputs = with python3Packages; [

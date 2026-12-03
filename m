From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint-themes: 2.4.5 -> 2.4.6
Date: Thu, 03 Dec 2026 06:02:35 +0000
Message-ID: <596921.patch.5af317354569@nixpkgs.nixlore.dev>
In-Reply-To: <596921@nixpkgs.nixlore.dev>
References: <596921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596921/commits/5af31735456936a940a3ef2cad87265a16f9c74c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mint-themes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mint-themes/package.nix b/pkgs/by-name/mi/mint-themes/package.nix
index 3acf1a1e600f..bb17bce2f8a1 100644
--- a/pkgs/by-name/mi/mint-themes/package.nix
+++ b/pkgs/by-name/mi/mint-themes/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mint-themes";
-  version = "2.4.5";
+  version = "2.4.6";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-themes";
     rev = version;
-    hash = "sha256-p4uq4HZWbCOrPqj1RfLoW4hT4a7rNWIpEhAusg1Y/1U=";
+    hash = "sha256-msRJk6La/omi54KjRpNuTZ5t54+QtERMoLmK6TtXAq8=";
   };
 
   nativeBuildInputs = [

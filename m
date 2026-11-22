From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] mint-themes: 2.4.4 -> 2.4.5
Date: Sun, 22 Nov 2026 15:05:40 +0000
Message-ID: <591760.patch.5ee9832815f9@nixpkgs.nixlore.dev>
In-Reply-To: <591760@nixpkgs.nixlore.dev>
References: <591760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591760/commits/5ee9832815f9bab333a8abaca9505bdb08a70ff8
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/mint-themes/compare/2.4.4...2.4.5
---
 pkgs/by-name/mi/mint-themes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mint-themes/package.nix b/pkgs/by-name/mi/mint-themes/package.nix
index f20148a1d4c4..3acf1a1e600f 100644
--- a/pkgs/by-name/mi/mint-themes/package.nix
+++ b/pkgs/by-name/mi/mint-themes/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mint-themes";
-  version = "2.4.4";
+  version = "2.4.5";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-themes";
     rev = version;
-    hash = "sha256-ULrbYE7KCuAGuPZOJAOqerggFET/rSgbFO3GxbPf61Q=";
+    hash = "sha256-p4uq4HZWbCOrPqj1RfLoW4hT4a7rNWIpEhAusg1Y/1U=";
   };
 
   nativeBuildInputs = [

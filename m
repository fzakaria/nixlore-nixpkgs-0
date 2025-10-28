From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitfetch: 1.2.1 -> 1.3.2
Date: Tue, 28 Oct 2025 20:15:01 +0000
Message-ID: <456562.patch.1e00a1869af8@nixpkgs.nixlore.dev>
In-Reply-To: <456562@nixpkgs.nixlore.dev>
References: <456562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456562/commits/1e00a1869af88546f9610eac3b0fa9d828050f4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitfetch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitfetch/package.nix b/pkgs/by-name/gi/gitfetch/package.nix
index 7f0f5636a118..7f0be92e1c63 100644
--- a/pkgs/by-name/gi/gitfetch/package.nix
+++ b/pkgs/by-name/gi/gitfetch/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gitfetch";
-  version = "1.2.1";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Matars";
     repo = "gitfetch";
     tag = "v${version}";
-    hash = "sha256-2cOfVv/snhluazyjwDuHEbbMq3cK+bsKYnnRmby0JDo=";
+    hash = "sha256-HAZUdGCITr4in0K/LOSZaMHZpPjrHxcg7kAF1J0vl1I=";
   };
 
   build-system = with python3Packages; [ setuptools ];

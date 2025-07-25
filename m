From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searxng: 0-unstable-2025-07-16 -> 0-unstable-2025-07-25
Date: Fri, 25 Jul 2025 23:20:42 +0000
Message-ID: <428471.patch.47fceadadfd8@nixpkgs.nixlore.dev>
In-Reply-To: <428471@nixpkgs.nixlore.dev>
References: <428471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428471/commits/47fceadadfd8da4e395ad0ecc649236762c86a2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 26ba1dc68bfc..323a9eb7cfb0 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -13,14 +13,14 @@ in
 python.pkgs.toPythonModule (
   python.pkgs.buildPythonApplication rec {
     pname = "searxng";
-    version = "0-unstable-2025-07-16";
+    version = "0-unstable-2025-07-25";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "searxng";
       repo = "searxng";
-      rev = "62fac1c6a9db94682f8ef686f0424a482663b288";
-      hash = "sha256-3Ma16EdQdqnXyz+ipH5qq9TF0+DwpNU2kq2RTgK5b/A=";
+      rev = "02cbdf468b316d9c9609d35ec2a9d0916c6def4c";
+      hash = "sha256-42mpor/N/gJvOwRF7bwXZflcIZGmNFNLTfg1lb/AEBk=";
     };
 
     postPatch = ''

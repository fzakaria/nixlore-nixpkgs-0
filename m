From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.firedrake-fiat: 2025.4.0 -> Zenodo_20250826.1
Date: Tue, 02 Sep 2025 20:40:28 +0000
Message-ID: <439711.patch.36ef00348826@nixpkgs.nixlore.dev>
In-Reply-To: <439711@nixpkgs.nixlore.dev>
References: <439711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439711/commits/36ef00348826468fb2e0c636ab670893ee326f20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/firedrake-fiat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/firedrake-fiat/default.nix b/pkgs/development/python-modules/firedrake-fiat/default.nix
index 10f348818690..df4219a0f84d 100644
--- a/pkgs/development/python-modules/firedrake-fiat/default.nix
+++ b/pkgs/development/python-modules/firedrake-fiat/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "firdrake-fiat";
-  version = "2025.4.0";
+  version = "Zenodo_20250826.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "firedrakeproject";
     repo = "fiat";
     tag = version;
-    hash = "sha256-i+hDpeg4SYRF7OK6uh1p1gVscyuJ4FjmyUUiLR7P7/A=";
+    hash = "sha256-t1APGznZ62A/L2Jqm5pkaQSIhLKiyUz6ou8kNx0iEO8=";
   };
 
   postPatch =

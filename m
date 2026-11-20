From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/31] python3Packages.mypy-boto3-support: 1.44.0 -> 1.44.6
Date: Fri, 20 Nov 2026 14:04:27 +0000
Message-ID: <590871.patch.5bb2fc12b685@nixpkgs.nixlore.dev>
In-Reply-To: <590871@nixpkgs.nixlore.dev>
References: <590871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590871/commits/5bb2fc12b68582062d1ec3d2e77ee92e9775eca4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 9a9fc615a3b7..9f3e089d63a1 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1330,8 +1330,8 @@ in
       "sha256-9QmqA/VYaY+O7Jxin5KMHOXsTddFlmiTK72qPrMHZaQ=";
 
   mypy-boto3-support =
-    buildMypyBoto3Package "support" "1.44.0"
-      "sha256-kEdFlcA5/gbc3Bw7/xcmRrUfJNbrIR0DY1XkHSjpjlo=";
+    buildMypyBoto3Package "support" "1.44.6"
+      "sha256-PAccSbdlFCTu7C0Du/tnifiz6MCf8WGEGIyWu5L54Kc=";
 
   mypy-boto3-support-app =
     buildMypyBoto3Package "support-app" "1.44.0"

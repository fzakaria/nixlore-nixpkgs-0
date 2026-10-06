From: "DPDmancul" <davide.peressoni@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayback-machine-archiver: 3.6.0 -> 4.1.0
Date: Tue, 06 Oct 2026 19:37:29 +0000
Message-ID: <570992.patch.90084e9af050@nixpkgs.nixlore.dev>
In-Reply-To: <570992@nixpkgs.nixlore.dev>
References: <570992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570992/commits/90084e9af050b06086cc77e19d14eb1e1a46b007
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayback-machine-archiver/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wayback-machine-archiver/package.nix b/pkgs/by-name/wa/wayback-machine-archiver/package.nix
index c2eb04f449e6..468dfc38e08c 100644
--- a/pkgs/by-name/wa/wayback-machine-archiver/package.nix
+++ b/pkgs/by-name/wa/wayback-machine-archiver/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "wayback-machine-archiver";
-  version = "3.6.0";
+  version = "4.1.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -15,12 +15,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "agude";
     repo = "wayback-machine-archiver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YIVrz+TUx2SFIDOCR/P+2R3jpXN1K+SM2xyiVL2Hjfo=";
+    sha256 = "sha256-FrMssgfqR+7mCo18DjaimJK4JREdXIG2dRJjOtAgB9k=";
   };
 
   build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
+    defusedxml
     requests
     python-dotenv
   ];

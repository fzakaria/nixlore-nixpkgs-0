From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pymupdf: remove spaces from existing patch name
Date: Mon, 23 Nov 2026 20:09:33 +0000
Message-ID: <592243.patch.be9a5fc07e38@nixpkgs.nixlore.dev>
In-Reply-To: <592243@nixpkgs.nixlore.dev>
References: <592243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592243/commits/be9a5fc07e38c44a893a42e3118928a88f74b880
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymupdf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index f07bbfbec260..f0ac072cf123 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -64,7 +64,7 @@ buildPythonPackage (finalAttrs: {
     ./conftest-dont-pip-install.patch
     # CVE-2026-82035
     (fetchpatch {
-      name = "extract_objects(): avoid path escape from directory";
+      name = "extract_objects-avoid-path-escape-from-directory.patch";
       url = "https://github.com/pymupdf/PyMuPDF/commit/b2c8f3a859fed35c379a44df566f770dc3e18605.patch";
       hash = "sha256-YW1UtGhDJh69YKPCtZS7MqsisbltEKZeGMFU3RUQVHw=";
     })

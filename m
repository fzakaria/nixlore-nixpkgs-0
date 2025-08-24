From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuir: 1.31.0 -> 1.31.1
Date: Sun, 24 Aug 2025 11:10:29 +0000
Message-ID: <436443.patch.88b0ebe026c8@nixpkgs.nixlore.dev>
In-Reply-To: <436443@nixpkgs.nixlore.dev>
References: <436443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436443/commits/88b0ebe026c8a6f0b0977edec04e7199bed0af0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuir/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuir/package.nix b/pkgs/by-name/tu/tuir/package.nix
index 638d639a9e38..3ff5f3874e50 100644
--- a/pkgs/by-name/tu/tuir/package.nix
+++ b/pkgs/by-name/tu/tuir/package.nix
@@ -7,14 +7,14 @@
 with python3Packages;
 buildPythonApplication rec {
   pname = "tuir";
-  version = "1.31.0";
+  version = "1.31.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "Chocimier";
     repo = "tuir";
     rev = "v${version}";
-    hash = "sha256-VYBtD3Ex6+iIRNvX6jF0b0iPvno41/58xCRydiyssvk=";
+    hash = "sha256-lUK6gXwvVjiYrJXMSFlzp07Yt+nSkU933J4vBJWOLlg=";
   };
 
   build-system = with python3Packages; [ setuptools ];

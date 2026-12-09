From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-smi: 6.8.1 -> 6.8.2
Date: Wed, 09 Dec 2026 15:55:53 +0000
Message-ID: <599893.patch.7ff23c68ac5a@nixpkgs.nixlore.dev>
In-Reply-To: <599893@nixpkgs.nixlore.dev>
References: <599893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599893/commits/7ff23c68ac5a0e0388b04131cb2d8474e578b45a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-smi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tt/tt-smi/package.nix b/pkgs/by-name/tt/tt-smi/package.nix
index 122b4b4ce5c7..d4a4896dc7a1 100644
--- a/pkgs/by-name/tt/tt-smi/package.nix
+++ b/pkgs/by-name/tt/tt-smi/package.nix
@@ -8,14 +8,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tt-smi";
-  version = "6.8.1";
+  version = "6.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tenstorrent";
     repo = "tt-smi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5rTDapc4GtpB1I1/rGLuaVu8m8DtiKCZXsoRg/UPunY=";
+    hash = "sha256-+NBoKdvoMTQt/1uMxRoYmHsL/kygWXrl3t7IJ5vIigA=";
   };
 
   build-system = with python3Packages; [ setuptools ];

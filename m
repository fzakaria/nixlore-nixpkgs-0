From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] typ2docx: add missing dependency click
Date: Thu, 12 Nov 2026 18:49:28 +0000
Message-ID: <587309.patch.7178945ccc8f@nixpkgs.nixlore.dev>
In-Reply-To: <587309@nixpkgs.nixlore.dev>
References: <587309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587309/commits/7178945ccc8f453a05a99ef88f807de9d198cb3e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typ2docx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ty/typ2docx/package.nix b/pkgs/by-name/ty/typ2docx/package.nix
index 174907362e0a..5602c6dcee67 100644
--- a/pkgs/by-name/ty/typ2docx/package.nix
+++ b/pkgs/by-name/ty/typ2docx/package.nix
@@ -52,6 +52,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   dependencies = with python3Packages; [
+    click
     pdf2docx
     pdfservices-sdk
     pypdf

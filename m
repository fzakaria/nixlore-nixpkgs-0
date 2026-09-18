From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/52] pdfding: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:36 +0000
Message-ID: <564645.patch.15d66e723c5a@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/15d66e723c5a7d6be945728c808d947808e01828
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfding/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
index a13cfc574b29..35ed4d2a3921 100644
--- a/pkgs/by-name/pd/pdfding/package.nix
+++ b/pkgs/by-name/pd/pdfding/package.nix
@@ -21,7 +21,6 @@ python.pkgs.buildPythonPackage (finalAttrs: {
   };
   pyproject = true;
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   # remove supervisor from dependencies, we use systemd

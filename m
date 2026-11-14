From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alpaca: add pandas
Date: Sat, 14 Nov 2026 21:46:40 +0000
Message-ID: <588366.patch.0329e01208a5@nixpkgs.nixlore.dev>
In-Reply-To: <588366@nixpkgs.nixlore.dev>
References: <588366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588366/commits/0329e01208a5dd2fb453a6d1f6ea13817721f087
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alpaca/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index 34a130714cd2..588d13a11f47 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -88,6 +88,7 @@ pythonPackages.buildPythonApplication rec {
       opencv4
       zstandard
       pythonPackages.ollama
+      pandas
     ]
     ++ markitdown.optional-dependencies.pptx
     ++ markitdown.optional-dependencies.docx

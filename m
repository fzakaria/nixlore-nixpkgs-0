From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/49] riffle: remove redundant __structuredAttrs
Date: Sat, 17 Oct 2026 12:32:00 +0000
Message-ID: <575230.patch.adadd4e40b71@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/adadd4e40b71a44d9b38bec96c4904c1cedc8430
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riffle/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ri/riffle/package.nix b/pkgs/by-name/ri/riffle/package.nix
index c4c3bce8e816..4618c9f10ae2 100644
--- a/pkgs/by-name/ri/riffle/package.nix
+++ b/pkgs/by-name/ri/riffle/package.nix
@@ -10,7 +10,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "riffle";
   version = "1.0.4";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Naved124";

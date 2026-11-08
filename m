From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/59] fedpkg: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:12 +0000
Message-ID: <584769.patch.e6a09ad707bb@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/e6a09ad707bbcc4d35813caa95d8f14e60574262
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fedpkg/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fe/fedpkg/package.nix b/pkgs/by-name/fe/fedpkg/package.nix
index 639988ab4e2b..6d867f0766a0 100644
--- a/pkgs/by-name/fe/fedpkg/package.nix
+++ b/pkgs/by-name/fe/fedpkg/package.nix
@@ -8,7 +8,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fedpkg";
   version = "1.48";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchgit {
     url = "https://forge.fedoraproject.org/packaging/fedpkg";

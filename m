From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/49] gitlabform: remove redundant __structuredAttrs
Date: Sat, 17 Oct 2026 12:31:57 +0000
Message-ID: <575230.patch.94b21b1c4f0b@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/94b21b1c4f0bbb1d6ab6dd70975a7bdaa74356be
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlabform/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitlabform/package.nix b/pkgs/by-name/gi/gitlabform/package.nix
index 8d515275ab01..421c64d6f61d 100644
--- a/pkgs/by-name/gi/gitlabform/package.nix
+++ b/pkgs/by-name/gi/gitlabform/package.nix
@@ -10,7 +10,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gitlabform";
   version = "6.2.4";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gitlabform";

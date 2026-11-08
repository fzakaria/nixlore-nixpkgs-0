From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/59] reproto: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:21 +0000
Message-ID: <584769.patch.30c4cde5dc4a@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/30c4cde5dc4a9f93cf95f3e11851e7be9d974e51
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reproto/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/re/reproto/package.nix b/pkgs/by-name/re/reproto/package.nix
index daaa7daebadb..01634beceea8 100644
--- a/pkgs/by-name/re/reproto/package.nix
+++ b/pkgs/by-name/re/reproto/package.nix
@@ -18,7 +18,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "reproto";
   version = "0.3.6";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "douzebis";

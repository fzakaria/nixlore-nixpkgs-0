From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] awscurl: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:32 +0000
Message-ID: <571869.patch.012758803b0b@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/012758803b0bffd1ee42cb4aeee00f435253a771
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscurl/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/aw/awscurl/package.nix b/pkgs/by-name/aw/awscurl/package.nix
index 353cc5b693b3..0e71f600d4e9 100644
--- a/pkgs/by-name/aw/awscurl/package.nix
+++ b/pkgs/by-name/aw/awscurl/package.nix
@@ -8,7 +8,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "awscurl";
   version = "0.44";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "okigan";

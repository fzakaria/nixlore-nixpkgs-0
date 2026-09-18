From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/52] porting-advisor-for-graviton: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:38 +0000
Message-ID: <564645.patch.1235a555ff94@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/1235a555ff940c95a9f2db4161257d8a7fc87fa4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/porting-advisor-for-graviton/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/po/porting-advisor-for-graviton/package.nix b/pkgs/by-name/po/porting-advisor-for-graviton/package.nix
index 8d93548d55d2..c775017e9342 100644
--- a/pkgs/by-name/po/porting-advisor-for-graviton/package.nix
+++ b/pkgs/by-name/po/porting-advisor-for-graviton/package.nix
@@ -20,7 +20,6 @@ buildPythonApplication (finalAttrs: {
   format = "other"; # Only has a requirements.txt
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "aws";

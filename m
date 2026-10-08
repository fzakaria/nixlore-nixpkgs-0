From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] kerbwolf: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:32 +0000
Message-ID: <571869.patch.2470a0680557@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/2470a0680557f21e8c8b9866ad773ed94accc068
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kerbwolf/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ke/kerbwolf/package.nix b/pkgs/by-name/ke/kerbwolf/package.nix
index 1070d723b1bb..1615df373f9f 100644
--- a/pkgs/by-name/ke/kerbwolf/package.nix
+++ b/pkgs/by-name/ke/kerbwolf/package.nix
@@ -10,8 +10,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "0.4.0";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "StrongWind1";
     repo = "KerbWolf";

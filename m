From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] aclpubcheck: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:21 +0000
Message-ID: <571869.patch.d6380b92481e@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/d6380b92481e72ce7bb93a2e6dee007c3b9c937d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/aclpubcheck/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ac/aclpubcheck/package.nix b/pkgs/by-name/ac/aclpubcheck/package.nix
index a7da380bbe13..a358aaefa490 100644
--- a/pkgs/by-name/ac/aclpubcheck/package.nix
+++ b/pkgs/by-name/ac/aclpubcheck/package.nix
@@ -17,8 +17,6 @@ python3Packages.buildPythonApplication {
     hash = "sha256-s9kegTZOZEgGx0Yj8jOfzAyjyy1EuabOybMDBoodRvo=";
   };
 
-  __structuredAttrs = true;
-
   build-system = with python3Packages; [
     setuptools
   ];

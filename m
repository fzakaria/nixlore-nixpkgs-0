From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] jwtcat: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:30 +0000
Message-ID: <571869.patch.94c8bc82f99e@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/94c8bc82f99ed6c23856893cf70932c9ba942558
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwtcat/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/jw/jwtcat/package.nix b/pkgs/by-name/jw/jwtcat/package.nix
index 33bacfa9b013..b5985e3454fb 100644
--- a/pkgs/by-name/jw/jwtcat/package.nix
+++ b/pkgs/by-name/jw/jwtcat/package.nix
@@ -9,8 +9,6 @@ python3Packages.buildPythonApplication {
   version = "0-unstable-2022-10-15";
   pyproject = false;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "aress31";
     repo = "jwtcat";

From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] credspy: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:48 +0000
Message-ID: <571869.patch.caf031099d0b@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/caf031099d0bd6f64844498361477bca50732768
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/credspy/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cr/credspy/package.nix b/pkgs/by-name/cr/credspy/package.nix
index f964103921ab..0b0e5319fe55 100644
--- a/pkgs/by-name/cr/credspy/package.nix
+++ b/pkgs/by-name/cr/credspy/package.nix
@@ -10,8 +10,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "1.0.0-unstable-2026-06-22";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "RedByte1337";
     repo = "CredSpy";

From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] remarkable-mouse: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:52:54 +0000
Message-ID: <564651.patch.e3e31cdd8341@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/e3e31cdd8341692299ef1d43969895c6ebf13ae9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remarkable-mouse/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/re/remarkable-mouse/package.nix b/pkgs/by-name/re/remarkable-mouse/package.nix
index ad90da564f0a..c7164e76ab2d 100644
--- a/pkgs/by-name/re/remarkable-mouse/package.nix
+++ b/pkgs/by-name/re/remarkable-mouse/package.nix
@@ -15,8 +15,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-/p+Vg5SzyIH2m0OWthKQ3xgV1KJlAlr1M0bdIi8O2Po=";
   };
 
-  __structuredAttrs = true;
-
   pyproject = true;
   build-system = with python3Packages; [
     hatchling

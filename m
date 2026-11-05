From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renpy: 8.5.3.26051504-unstable-2026-05-17 -> 8.5.3.26051504
Date: Thu, 05 Nov 2026 10:16:52 +0000
Message-ID: <583553.patch.b2fa5337665a@nixpkgs.nixlore.dev>
In-Reply-To: <583553@nixpkgs.nixlore.dev>
References: <583553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583553/commits/b2fa5337665a1f1bf0e443dc406573490523d699
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renpy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
index 742b4d7ae4a8..6b9321e739f0 100644
--- a/pkgs/by-name/re/renpy/package.nix
+++ b/pkgs/by-name/re/renpy/package.nix
@@ -88,7 +88,7 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renpy";
   # 8.5.3 tag is on fix branch, but we need new dependency lookup behavior (currently only on master branch)
-  version = "8.5.3.26051504-unstable-2026-05-17";
+  version = "8.5.3.26051504";
 
   src = fetchFromGitHub {
     owner = "renpy";

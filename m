From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cracklib: enable structuredAttrs
Date: Sat, 31 Oct 2026 12:45:23 +0000
Message-ID: <581393.patch.95b824cd1619@nixpkgs.nixlore.dev>
In-Reply-To: <581393@nixpkgs.nixlore.dev>
References: <581393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581393/commits/95b824cd16198a21336b7aaa50c8d55c2cf9dda0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cracklib/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cr/cracklib/package.nix b/pkgs/by-name/cr/cracklib/package.nix
index 9a1c37363f51..dd04d81a4823 100644
--- a/pkgs/by-name/cr/cracklib/package.nix
+++ b/pkgs/by-name/cr/cracklib/package.nix
@@ -71,6 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/cracklib/cracklib";
     description = "Password checking library";

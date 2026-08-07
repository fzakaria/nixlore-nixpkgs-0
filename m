From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] oculante: fix version date
Date: Fri, 07 Aug 2026 01:27:13 +0000
Message-ID: <550063.patch.2a705b61cd0e@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/2a705b61cd0efec3496f8cc0116399c68935ed63
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/woelper/oculante/commit/51b9f70b35e09850baee85971720b8d3ac49c80b was made at 2025-08-30
---
 pkgs/by-name/oc/oculante/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/oculante/package.nix b/pkgs/by-name/oc/oculante/package.nix
index f1c0f2df5c3f..f5807f778fae 100644
--- a/pkgs/by-name/oc/oculante/package.nix
+++ b/pkgs/by-name/oc/oculante/package.nix
@@ -23,7 +23,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oculante";
-  version = "0.9.2.1-unstable-2025-10-08";
+  version = "0.9.2.1-unstable-2025-08-30";
 
   src = fetchFromGitHub {
     owner = "woelper";

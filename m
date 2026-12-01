From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] oculante: unbreak on darwin
Date: Tue, 01 Dec 2026 13:00:43 +0000
Message-ID: <596097.patch.558314f4a4ec@nixpkgs.nixlore.dev>
In-Reply-To: <596097@nixpkgs.nixlore.dev>
References: <596097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596097/commits/558314f4a4ec1f0cabe7b7bdd813995fa0cc3ca2
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/oc/oculante/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/oc/oculante/package.nix b/pkgs/by-name/oc/oculante/package.nix
index 690719440bf3..bb2637936e98 100644
--- a/pkgs/by-name/oc/oculante/package.nix
+++ b/pkgs/by-name/oc/oculante/package.nix
@@ -89,7 +89,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Minimalistic crossplatform image viewer written in Rust";
     homepage = "https://github.com/woelper/oculante";
     changelog = "https://github.com/woelper/oculante/blob/${finalAttrs.version}/CHANGELOG.md";

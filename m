From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtb: fix license
Date: Thu, 08 Oct 2026 12:44:47 +0000
Message-ID: <571711.patch.528c6be4b0f8@nixpkgs.nixlore.dev>
In-Reply-To: <571711@nixpkgs.nixlore.dev>
References: <571711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571711/commits/528c6be4b0f8f0106be7a97363f021a0fad088ed
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/xt/xtb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xt/xtb/package.nix b/pkgs/by-name/xt/xtb/package.nix
index ea5836ea5cb5..9157a6025f91 100644
--- a/pkgs/by-name/xt/xtb/package.nix
+++ b/pkgs/by-name/xt/xtb/package.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Semiempirical Extended Tight-Binding Program Package";
     homepage = "https://github.com/grimme-lab/xtb";
     # changelog = "https://github.com/grimme-lab/xtb/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [
       GaetanLepage
       sheepforce

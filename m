From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lpac: add meta.changelog attribute
Date: Thu, 21 Aug 2025 13:24:47 +0000
Message-ID: <435574.patch.d6a1de56939b@nixpkgs.nixlore.dev>
In-Reply-To: <435574@nixpkgs.nixlore.dev>
References: <435574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435574/commits/d6a1de56939bd6bd1190049a6662be1e7fbeee99
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lpac/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lp/lpac/package.nix b/pkgs/by-name/lp/lpac/package.nix
index 630ba90a31ab..904bb7941ed0 100644
--- a/pkgs/by-name/lp/lpac/package.nix
+++ b/pkgs/by-name/lp/lpac/package.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "C-based eUICC LPA";
     homepage = "https://github.com/estkme-group/lpac";
     mainProgram = "lpac";
+    changelog = "https://github.com/estkme-group/lpac/releases/tag/v${finalAttrs.version}";
     license = [ lib.licenses.agpl3Plus ] ++ optional withLibeuicc lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ sarcasticadmin ];
     platforms = lib.platforms.all;

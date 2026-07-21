From: "Gabgobie" <105999094+Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass-cli: Update license
Date: Tue, 21 Jul 2026 20:07:22 +0000
Message-ID: <544324.patch.2d74a92b3a7e@nixpkgs.nixlore.dev>
In-Reply-To: <544324@nixpkgs.nixlore.dev>
References: <544324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544324/commits/2d74a92b3a7e4407f96f9e52b2a5096e8d221fbe
X-GitHub-Login: Gabgobie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- closes #544297
- pulls license change from #529921
- <https://github.com/protonpass/pass-cli/tree/554fa9217c9451c3accaa52ad39d9141a9089911?tab=License-1-ov-file>
- Applies suggestion from @GraysonTinker <https://github.com/NixOS/nixpkgs/pull/544324#discussion_r3626676241>
---
 pkgs/by-name/pr/proton-pass-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
index 7d48c6754153..07bbf6f3450b 100644
--- a/pkgs/by-name/pr/proton-pass-cli/package.nix
+++ b/pkgs/by-name/pr/proton-pass-cli/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Command-line interface for managing your Proton Pass vaults, items, and secrets";
     homepage = "https://github.com/protonpass/pass-cli";
-    license = lib.licenses.unfree;
+    license = lib.licenses.gpl3Plus;
     mainProgram = "pass-cli";
     maintainers = with lib.maintainers; [ delafthi ];
     platforms = lib.attrNames finalAttrs.passthru.sources;

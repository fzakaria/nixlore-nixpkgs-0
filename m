From: "Gabgobie" <105999094+Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-pass-cli: Update license
Date: Thu, 23 Jul 2026 14:17:50 +0000
Message-ID: <544873.patch.36ad1e809a9f@nixpkgs.nixlore.dev>
In-Reply-To: <544873@nixpkgs.nixlore.dev>
References: <544873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544873/commits/36ad1e809a9f52f17eca573ff5a1a97d5c6aae92
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- closes #544297
- pulls license change from #529921
- <https://github.com/protonpass/pass-cli/tree/554fa9217c9451c3accaa52ad39d9141a9089911?tab=License-1-ov-file>
- Applies suggestion from @GraysonTinker <https://github.com/NixOS/nixpkgs/pull/544324#discussion_r3626676241>

(cherry picked from commit 2d74a92b3a7e4407f96f9e52b2a5096e8d221fbe)
---
 pkgs/by-name/pr/proton-pass-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
index 425cc765bae0..8fbca80713de 100644
--- a/pkgs/by-name/pr/proton-pass-cli/package.nix
+++ b/pkgs/by-name/pr/proton-pass-cli/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Command-line interface for managing your Proton Pass vaults, items, and secrets";
     homepage = "https://github.com/protonpass/pass-cli";
-    license = lib.licenses.unfree;
+    license = lib.licenses.gpl3Plus;
     mainProgram = "pass-cli";
     maintainers = with lib.maintainers; [ delafthi ];
     platforms = lib.attrNames finalAttrs.passthru.sources;

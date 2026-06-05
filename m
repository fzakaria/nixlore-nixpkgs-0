From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] akkuPackages.*: set meta.generated = true;
Date: Fri, 05 Jun 2026 08:28:04 +0000
Message-ID: <528290.patch.01dd4d3230b9@nixpkgs.nixlore.dev>
In-Reply-To: <528290@nixpkgs.nixlore.dev>
References: <528290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528290/commits/01dd4d3230b9d3802950c3667bb3fd459d5346e7
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/tools/package-management/akku/akkuDerivation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/akku/akkuDerivation.nix b/pkgs/tools/package-management/akku/akkuDerivation.nix
index 59ede90eb1aa..8fb78e1128f1 100644
--- a/pkgs/tools/package-management/akku/akkuDerivation.nix
+++ b/pkgs/tools/package-management/akku/akkuDerivation.nix
@@ -115,6 +115,7 @@ stdenv.mkDerivation (
     '';
     meta = {
       inherit (akku.meta) platforms;
+      generated = true;
     }
     // args.meta or { };
     setupHook = ./setup-hook.sh;

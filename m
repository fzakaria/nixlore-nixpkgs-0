From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antigravity-cli: add taranarmo as maintainer
Date: Wed, 26 Aug 2026 07:34:00 +0000
Message-ID: <556664.patch.834000c071c7@nixpkgs.nixlore.dev>
In-Reply-To: <556664@nixpkgs.nixlore.dev>
References: <556664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556664/commits/834000c071c743f20ec82773f4c4822ec5148ca2
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
index e9eb498d40ff..3d99be7caa12 100644
--- a/pkgs/by-name/an/antigravity-cli/package.nix
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -67,6 +67,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       adrielvelazquez
       u3kkasha
+      taranarmo
     ];
     platforms = lib.attrNames sourceData;
     mainProgram = "agy";

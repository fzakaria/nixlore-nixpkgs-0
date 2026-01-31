From: "Remi Akirazar" <randormi@devcpu.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] package.nix: remove niraethm from maintainers list
Date: Sat, 31 Jan 2026 23:23:22 +0000
Message-ID: <485767.patch.8e99b4965ecd@nixpkgs.nixlore.dev>
In-Reply-To: <485767@nixpkgs.nixlore.dev>
References: <485767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485767/commits/8e99b4965ecdd29f80044e6a3090b3e45fa43bfa
X-GitHub-Login: randormi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 5d71254e704e..333a51bf753f 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -130,7 +130,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       artturin
       gigglesquid
-      niraethm
       dtomvan
     ];
     mainProgram = "vintagestory";

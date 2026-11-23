From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] atasm: add meta.mainProgram
Date: Mon, 23 Nov 2026 14:06:10 +0000
Message-ID: <592141.patch.876ca799831e@nixpkgs.nixlore.dev>
In-Reply-To: <592141@nixpkgs.nixlore.dev>
References: <592141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592141/commits/876ca799831e60f28c915e0534a7319e51df4dea
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atasm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/at/atasm/package.nix b/pkgs/by-name/at/atasm/package.nix
index 74296cddf693..23c4b09456b8 100644
--- a/pkgs/by-name/at/atasm/package.nix
+++ b/pkgs/by-name/at/atasm/package.nix
@@ -61,5 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/CycoPH/atasm/releases/tag/V${finalAttrs.version}";
     maintainers = [ ];
     platforms = with lib.platforms; unix;
+    mainProgram = "atasm";
   };
 })

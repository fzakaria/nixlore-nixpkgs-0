From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {mir,mir_2_15}: Drop onny from meta.maintainers
Date: Wed, 12 Nov 2025 17:24:13 +0000
Message-ID: <460985.patch.c9deaa11f417@nixpkgs.nixlore.dev>
In-Reply-To: <460985@nixpkgs.nixlore.dev>
References: <460985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460985/commits/c9deaa11f417abe14fe7e6f606b3c7b639d8e57b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mir/common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index f28c27aded5b..dc4111c165e7 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -235,7 +235,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/canonical/mir/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      onny
       OPNA2608
     ];
     # Onle LE has valid graphics buffer formats

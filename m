From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: add meta.mainProgram
Date: Mon, 03 Aug 2026 10:50:08 +0000
Message-ID: <548769.patch.8fba5e3aa208@nixpkgs.nixlore.dev>
In-Reply-To: <548769@nixpkgs.nixlore.dev>
References: <548769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548769/commits/8fba5e3aa20802ca7f2507521c676d410530301c
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darktable/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 88e96055a2db..844ba190a7da 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -225,6 +225,7 @@ stdenv.mkDerivation rec {
     description = "Virtual lighttable and darkroom for photographers";
     homepage = "https://www.darktable.org";
     changelog = "https://github.com/darktable-org/darktable/releases/tag/release-${version}";
+    mainProgram = "darktable";
     license = lib.licenses.gpl3Plus;
     platforms = with lib.platforms; linux ++ darwin;
     maintainers = with lib.maintainers; [

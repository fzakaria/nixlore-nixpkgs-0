From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] river-classic: update license to GPL-3.0-only
Date: Mon, 05 Jan 2026 21:00:16 +0000
Message-ID: <477278.patch.49b34124b36f@nixpkgs.nixlore.dev>
In-Reply-To: <477278@nixpkgs.nixlore.dev>
References: <477278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477278/commits/49b34124b36ff4d47c871a108b3fa6b32bdad06e
X-GitHub-Login: c3lphie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

river-classic, previously know as river has update their license to
GPL-3.0-only in
[79d7775a3de5](https://codeberg.org/river/river-classic/commit/79d7775a3de5).

(cherry picked from commit 2d98e3319fde601527254d1a4acdcdceb5680e9e)
---
 pkgs/by-name/ri/river-classic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/river-classic/package.nix b/pkgs/by-name/ri/river-classic/package.nix
index 408e3c67ff70..42d82834a8ec 100644
--- a/pkgs/by-name/ri/river-classic/package.nix
+++ b/pkgs/by-name/ri/river-classic/package.nix
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
       the river 0.4.0 release.
     '';
     changelog = "https://codeberg.org/river/river-classic/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Plus;
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       adamcstephens
       moni

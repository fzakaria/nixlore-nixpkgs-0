From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] anki: meta: add changelog
Date: Fri, 24 Jul 2026 21:29:44 +0000
Message-ID: <545398.patch.80084dbcadaf@nixpkgs.nixlore.dev>
In-Reply-To: <545398@nixpkgs.nixlore.dev>
References: <545398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545398/commits/80084dbcadafc67331a2ed9f4acb11a4070ad505
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index a4fdea9dca4c..1b7bacf5b7ad 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -354,6 +354,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       or even practicing guitar chords!
     '';
     homepage = "https://apps.ankiweb.net";
+    changelog = "https://github.com/ankitects/anki/releases/tag/${finalAttrs.version}";
     license = lib.licenses.agpl3Plus;
     inherit (mesa.meta) platforms;
     maintainers = with lib.maintainers; [

From: "Kan-Ru Chen" <kanru@kanru.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-engines.chewing: 2.1.7 -> 2.2.0
Date: Wed, 30 Sep 2026 15:57:21 +0000
Message-ID: <568718.patch.f71bc70950de@nixpkgs.nixlore.dev>
In-Reply-To: <568718@nixpkgs.nixlore.dev>
References: <568718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568718/commits/f71bc70950dea881ba4842f8c83c3b37159ecfcb
X-GitHub-Login: kanru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-chewing/default.nix            | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix
index 197eb1c046b4..34de108836ed 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   cmake,
   pkg-config,
   wrapGAppsHook4,
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ibus-chewing";
-  version = "2.1.7";
+  version = "2.2.0";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "chewing";
     repo = "ibus-chewing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3lNzQHuWFreIf4M6z4St5ZfOwjAJOMBLwzOI8KTCTEw=";
+    hash = "sha256-0kXAvvbOsTUMmno6zzpRqpYb9xQlD4iwC1WNf5cMsSw=";
   };
 
   nativeBuildInputs = [
@@ -42,8 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     isIbusEngine = true;
     description = "Chewing engine for IBus";
-    homepage = "https://github.com/chewing/ibus-chewing";
-    changelog = "https://github.com/chewing/ibus-chewing/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    homepage = "https://codeberg.org/chewing/ibus-chewing";
+    changelog = "https://codeberg.org/chewing/ibus-chewing/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ ShamrockLee ];
     platforms = lib.platforms.linux;

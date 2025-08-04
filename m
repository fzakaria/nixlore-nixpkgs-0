From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keybase: Add meta.mainProgram
Date: Mon, 04 Aug 2025 20:28:55 +0000
Message-ID: <431016.patch.9ea67190fbf5@nixpkgs.nixlore.dev>
In-Reply-To: <431016@nixpkgs.nixlore.dev>
References: <431016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431016/commits/9ea67190fbf59140b1c458b9255db1ddde18c505
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keybase/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
index d0be504b940b..ab2ad78f66f9 100644
--- a/pkgs/tools/security/keybase/default.nix
+++ b/pkgs/tools/security/keybase/default.nix
@@ -41,6 +41,7 @@ buildGoModule rec {
   meta = with lib; {
     homepage = "https://www.keybase.io/";
     description = "Keybase official command-line utility and service";
+    mainProgram = "keybase";
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [
       avaq

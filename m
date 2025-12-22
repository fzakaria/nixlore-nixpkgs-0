From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vicinae: make description more style-guide-compliant
Date: Mon, 22 Dec 2025 06:42:32 +0000
Message-ID: <473189.patch.656ae068f23a@nixpkgs.nixlore.dev>
In-Reply-To: <473189@nixpkgs.nixlore.dev>
References: <473189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473189/commits/656ae068f23a53a00598685af35bca3eae1168a3
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, the description should not start with an article (the/a/an)
and should avoid the use of personal pronouns like "you". Admittedly this
is a minor and subjective change, but we should be enforcing style
requirements more stringently in Nixpkgs anyway.
---
 pkgs/by-name/vi/vicinae/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index d4bbc5999cb4..fc7e8e8a6306 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -101,7 +101,7 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = ./update.sh;
 
   meta = {
-    description = "A focused launcher for your desktop — native, fast, extensible";
+    description = "Native, fast, extensible launcher for the desktop";
     homepage = "https://github.com/vicinaehq/vicinae";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [

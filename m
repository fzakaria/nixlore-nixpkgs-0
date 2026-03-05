From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rofi-rbw: adopt
Date: Thu, 05 Mar 2026 15:29:34 +0000
Message-ID: <496913.patch.d90719f9040e@nixpkgs.nixlore.dev>
In-Reply-To: <496913@nixpkgs.nixlore.dev>
References: <496913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496913/commits/d90719f9040e7682c20193b7169e111b95f997b2
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-rbw/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ro/rofi-rbw/package.nix b/pkgs/by-name/ro/rofi-rbw/package.nix
index 5afbce4d3b3e..fbd9bf360808 100644
--- a/pkgs/by-name/ro/rofi-rbw/package.nix
+++ b/pkgs/by-name/ro/rofi-rbw/package.nix
@@ -64,6 +64,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     maintainers = with lib.maintainers; [
       equirosa
       dit7ya
+      nim65s
     ];
     platforms = lib.platforms.linux;
     mainProgram = "rofi-rbw";

From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdt-language-server: add yvnth as maintainer
Date: Sat, 04 Jul 2026 18:21:08 +0000
Message-ID: <538453.patch.c9b823b34b6f@nixpkgs.nixlore.dev>
In-Reply-To: <538453@nixpkgs.nixlore.dev>
References: <538453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538453/commits/c9b823b34b6fa60e93fb530e623a12e18bde3935
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jd/jdt-language-server/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/jd/jdt-language-server/package.nix b/pkgs/by-name/jd/jdt-language-server/package.nix
index dbfa2cd31415..d1d6ece311e5 100644
--- a/pkgs/by-name/jd/jdt-language-server/package.nix
+++ b/pkgs/by-name/jd/jdt-language-server/package.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       matt-snider
       wenjinnn
+      yvnth
     ];
     platforms = lib.platforms.all;
     mainProgram = "jdtls";

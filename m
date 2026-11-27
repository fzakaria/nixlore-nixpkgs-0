From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fluidsynth: add `keenanweaver` to maintainers
Date: Fri, 27 Nov 2026 22:23:22 +0000
Message-ID: <594361.patch.a2fb8a0cc9ed@nixpkgs.nixlore.dev>
In-Reply-To: <594361@nixpkgs.nixlore.dev>
References: <594361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594361/commits/a2fb8a0cc9edfc356c7002173880e2ad40a69ad2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eeb7d7c7bce8c3ce6054288731003fbf3cdc4b22)
---
 pkgs/by-name/fl/fluidsynth/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
index e557480dd5c2..338b4592d8b6 100644
--- a/pkgs/by-name/fl/fluidsynth/package.nix
+++ b/pkgs/by-name/fl/fluidsynth/package.nix
@@ -139,6 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
       guylamar2006
+      keenanweaver
     ];
     platforms = lib.platforms.unix;
     mainProgram = "fluidsynth";

From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cyberduck: add maintainer iedame
Date: Sun, 21 Sep 2025 20:48:16 +0000
Message-ID: <445058.patch.9dcf174c4653@nixpkgs.nixlore.dev>
In-Reply-To: <445058@nixpkgs.nixlore.dev>
References: <445058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445058/commits/9dcf174c465352a8b926acad56e1ef9dc4640704
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f4537eb3207fd6e019c26da5815a93eda1e6fd02)
---
 pkgs/by-name/cy/cyberduck/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cy/cyberduck/package.nix b/pkgs/by-name/cy/cyberduck/package.nix
index 8ec704005524..cc77e28457b8 100644
--- a/pkgs/by-name/cy/cyberduck/package.nix
+++ b/pkgs/by-name/cy/cyberduck/package.nix
@@ -53,6 +53,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       emilytrau
       DimitarNestorov
+      iedame
     ];
     platforms = lib.platforms.darwin;
     mainProgram = "cyberduck";

From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cyberduck: add maintainer iedame
Date: Sun, 21 Sep 2025 17:29:48 +0000
Message-ID: <445016.patch.f4537eb3207f@nixpkgs.nixlore.dev>
In-Reply-To: <445016@nixpkgs.nixlore.dev>
References: <445016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445016/commits/f4537eb3207fd6e019c26da5815a93eda1e6fd02
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

From: "Nia" <hakase@litdevs.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] raycast: add nyakase as maintainer
Date: Thu, 17 Sep 2026 17:31:51 +0000
Message-ID: <564294.patch.71646b489900@nixpkgs.nixlore.dev>
In-Reply-To: <564294@nixpkgs.nixlore.dev>
References: <564294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564294/commits/71646b489900f2158b26721b54091c0d45ce904e
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raycast/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ra/raycast/package.nix b/pkgs/by-name/ra/raycast/package.nix
index 6b416a78432a..804efceeca79 100644
--- a/pkgs/by-name/ra/raycast/package.nix
+++ b/pkgs/by-name/ra/raycast/package.nix
@@ -75,6 +75,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mainProgram = "raycast";
     maintainers = with lib.maintainers; [
       lovesegfault
+      nyakase
       stepbrobd
       _4evy
     ];

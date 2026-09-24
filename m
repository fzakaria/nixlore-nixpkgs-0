From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] navidrome: add RossSmyth to maintainers
Date: Thu, 24 Sep 2026 13:38:06 +0000
Message-ID: <566514.patch.562a8d2a7590@nixpkgs.nixlore.dev>
In-Reply-To: <566514@nixpkgs.nixlore.dev>
References: <566514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566514/commits/562a8d2a7590b1a48b937ca68c2af73571456e13
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c1ce6ad8bef717c49b33ba8ada5310c8df07090e)
---
 pkgs/by-name/na/navidrome/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
index ab47fc3cdd53..e7837d653de0 100644
--- a/pkgs/by-name/na/navidrome/package.nix
+++ b/pkgs/by-name/na/navidrome/package.nix
@@ -114,6 +114,7 @@ buildGo127Module (finalAttrs: {
     maintainers = with lib.maintainers; [
       aciceri
       tebriel
+      RossSmyth
     ];
     # Broken on Darwin: sandbox-exec: pattern serialization length exceeds maximum (NixOS/nix#4119)
     broken = stdenv.hostPlatform.isDarwin;

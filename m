From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mas: add kinnrai as maintainer
Date: Mon, 12 Oct 2026 18:24:59 +0000
Message-ID: <573304.patch.f4e96b0571ca@nixpkgs.nixlore.dev>
In-Reply-To: <573304@nixpkgs.nixlore.dev>
References: <573304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573304/commits/f4e96b0571cad6f1cc00ff548a539304bd9294c7
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mas/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
index 2b46f7eec175..9905d36b58fb 100644
--- a/pkgs/by-name/ma/mas/package.nix
+++ b/pkgs/by-name/ma/mas/package.nix
@@ -71,6 +71,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       zachcoyle
       tiferrei
+      kinnrai
     ];
     platforms = [
       "aarch64-darwin"

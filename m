From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bstone: update homepage
Date: Thu, 28 May 2026 01:36:55 +0000
Message-ID: <525084.patch.68bd5bab945e@nixpkgs.nixlore.dev>
In-Reply-To: <525084@nixpkgs.nixlore.dev>
References: <525084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525084/commits/68bd5bab945e60dd7882b3813a1e37ec4064651a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bstone/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bs/bstone/package.nix b/pkgs/by-name/bs/bstone/package.nix
index 5479ea4facad..373340fb052a 100644
--- a/pkgs/by-name/bs/bstone/package.nix
+++ b/pkgs/by-name/bs/bstone/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Unofficial source port for the Blake Stone series";
-    homepage = "https://github.com/bibendovsky/bstone";
+    homepage = "https://bibendovsky.github.io/bstone";
     changelog = "https://github.com/bibendovsky/bstone/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = with lib.licenses; [
       gpl2Plus # Original game source code

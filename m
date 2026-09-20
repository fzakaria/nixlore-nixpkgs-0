From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] osmo: fix homepage
Date: Sun, 20 Sep 2026 03:08:39 +0000
Message-ID: <565116.patch.9d9aca1677fb@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/9d9aca1677fbcb47f6dfe9948d1dc345febfeb35
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/osmo/package.nix b/pkgs/by-name/os/osmo/package.nix
index 85f21505a7d1..6ef23f460478 100644
--- a/pkgs/by-name/os/osmo/package.nix
+++ b/pkgs/by-name/os/osmo/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Handy personal organizer";
     mainProgram = "osmo";
-    homepage = "https://clayo.org/osmo/";
+    homepage = "https://sourceforge.net/projects/osmo-pim/";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ pSub ];

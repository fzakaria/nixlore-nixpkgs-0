From: "Mica" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: remove paperdigits as maintainer
Date: Wed, 15 Jul 2026 18:09:48 +0000
Message-ID: <542316.patch.83c87b6daaf4@nixpkgs.nixlore.dev>
In-Reply-To: <542316@nixpkgs.nixlore.dev>
References: <542316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542316/commits/83c87b6daaf4fa2f9e738bfd03359bc7c88a14d0
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darktable/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index d70fc071213a..00b9c8d1264e 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -237,7 +237,6 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       flosse
       mrVanDalo
-      paperdigits
       freyacodes
     ];
   };

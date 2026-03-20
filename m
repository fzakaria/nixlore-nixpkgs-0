From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] poco: add hythera as maintainer
Date: Fri, 20 Mar 2026 16:28:44 +0000
Message-ID: <501671.patch.baeefc9276b6@nixpkgs.nixlore.dev>
In-Reply-To: <501671@nixpkgs.nixlore.dev>
References: <501671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501671/commits/baeefc9276b667bc38db2b4eb3c85d8ec779a7cf
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poco/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
index a0aad31cf36e..22a783f84e61 100644
--- a/pkgs/by-name/po/poco/package.nix
+++ b/pkgs/by-name/po/poco/package.nix
@@ -110,6 +110,7 @@ stdenv.mkDerivation rec {
     description = "Cross-platform C++ libraries with a network/internet focus";
     license = lib.licenses.boost;
     maintainers = with lib.maintainers; [
+      hythera
       tomodachi94
     ];
     platforms = lib.platforms.unix;

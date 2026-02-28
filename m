From: "Michaili K" <git@michaili.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] polymath: add michailik to maintainers
Date: Sat, 28 Feb 2026 05:28:35 +0000
Message-ID: <495100.patch.2bd7b9d69650@nixpkgs.nixlore.dev>
In-Reply-To: <495100@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100/commits/2bd7b9d69650635b5a0620323924aa7d39e0550a
X-GitHub-Login: DarkJaguar91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polymath/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/polymath/package.nix b/pkgs/by-name/po/polymath/package.nix
index 96108ce75459..31a42bebb4a6 100644
--- a/pkgs/by-name/po/polymath/package.nix
+++ b/pkgs/by-name/po/polymath/package.nix
@@ -75,6 +75,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       darkjaguar91
+      michailik
     ];
     platforms = [ "x86_64-linux" ];
   };

From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddnet: remove ncfavier as maintainer
Date: Fri, 13 Mar 2026 20:54:19 +0000
Message-ID: <499672.patch.00f4587e7af0@nixpkgs.nixlore.dev>
In-Reply-To: <499672@nixpkgs.nixlore.dev>
References: <499672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499672/commits/00f4587e7af0307f38fc4152dc14bd82d081cc14
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddnet/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/dd/ddnet/package.nix b/pkgs/by-name/dd/ddnet/package.nix
index 97e29e8654ad..161d9a1cda5b 100644
--- a/pkgs/by-name/dd/ddnet/package.nix
+++ b/pkgs/by-name/dd/ddnet/package.nix
@@ -130,7 +130,6 @@ stdenv.mkDerivation rec {
       cc-by-sa-30
     ];
     maintainers = with lib.maintainers; [
-      ncfavier
       Scrumplex
       sirseruju
     ];

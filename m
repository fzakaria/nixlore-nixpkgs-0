From: "Kate" <kate@tempergate.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] removed pcpp from python3 depandence
Date: Sun, 10 Aug 2025 05:33:52 +0000
Message-ID: <432441.patch.42649af0834b@nixpkgs.nixlore.dev>
In-Reply-To: <432441@nixpkgs.nixlore.dev>
References: <432441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432441/commits/42649af0834b16116ea11f66b67eedc0d5bdca04
X-GitHub-Login: tempergate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/far2l/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index bb6cd600697d..20a65d2055b3 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -81,7 +81,6 @@ stdenv.mkDerivation rec {
       [
         python
         cffi
-        pcpp
       ]
     );
 

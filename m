From: "Gabriel Garnica" <base@gbr.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] helium: syntax fix
Date: Mon, 29 Jun 2026 19:40:17 +0000
Message-ID: <536771.patch.dc43169b73ee@nixpkgs.nixlore.dev>
In-Reply-To: <536771@nixpkgs.nixlore.dev>
References: <536771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536771/commits/dc43169b73ee2ff5625f1ae4b77bfc3cfe444a5d
X-GitHub-Login: garnicag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helium/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helium/package.nix b/pkgs/by-name/he/helium/package.nix
index ff2e0a3b2795..3f905424e088 100644
--- a/pkgs/by-name/he/helium/package.nix
+++ b/pkgs/by-name/he/helium/package.nix
@@ -4,7 +4,7 @@
   lib,
   nix-update-script,
 }:
-let.
+let
   pname = "helium";
   version = "0.13.6.1";
 

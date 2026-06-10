From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] andcli: set __structuredAttrs
Date: Wed, 10 Jun 2026 11:10:02 +0000
Message-ID: <530310.patch.73a991196dda@nixpkgs.nixlore.dev>
In-Reply-To: <530310@nixpkgs.nixlore.dev>
References: <530310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530310/commits/73a991196dda93c2da3a6277a2f21241dcf17e5c
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/andcli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/an/andcli/package.nix b/pkgs/by-name/an/andcli/package.nix
index cc2d1bd4dfcb..f06566d534fc 100644
--- a/pkgs/by-name/an/andcli/package.nix
+++ b/pkgs/by-name/an/andcli/package.nix
@@ -11,6 +11,8 @@ buildGoModule (finalAttrs: {
   pname = "andcli";
   version = "2.7.0";
 
+  __structuredAttrs = true;
+
   subPackages = [ "cmd/andcli" ];
 
   src = fetchFromGitHub {

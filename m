From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] andcli: set __structuredAttrs
Date: Wed, 24 Jun 2026 13:47:33 +0000
Message-ID: <534953.patch.8923f991fd30@nixpkgs.nixlore.dev>
In-Reply-To: <534953@nixpkgs.nixlore.dev>
References: <534953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534953/commits/8923f991fd3057f0b49561be0739af20716d272c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 73a991196dda93c2da3a6277a2f21241dcf17e5c)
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

From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnixxml: fix invalid unstable version scheme
Date: Tue, 22 Sep 2026 13:50:11 +0000
Message-ID: <565855.patch.6e8d99ee4e01@nixpkgs.nixlore.dev>
In-Reply-To: <565855@nixpkgs.nixlore.dev>
References: <565855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565855/commits/6e8d99ee4e01a45eff78f66bcf17bf9860b29d06
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/li/libnixxml/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libnixxml/package.nix b/pkgs/by-name/li/libnixxml/package.nix
index 1919f788cc0a..a49a2cc78424 100644
--- a/pkgs/by-name/li/libnixxml/package.nix
+++ b/pkgs/by-name/li/libnixxml/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation {
   pname = "libnixxml";
-  version = "unstable-2020-06-25";
+  version = "0-unstable-2020-06-25";
 
   src = fetchFromGitHub {
     owner = "svanderburg";

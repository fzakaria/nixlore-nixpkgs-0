From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyleds: fix invalid unstable version scheme
Date: Tue, 22 Sep 2026 17:03:48 +0000
Message-ID: <565928.patch.faf8e8235058@nixpkgs.nixlore.dev>
In-Reply-To: <565928@nixpkgs.nixlore.dev>
References: <565928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565928/commits/faf8e8235058b88e516a4a8ad6a4dd0f9f2dd49f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/ke/keyleds/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keyleds/package.nix b/pkgs/by-name/ke/keyleds/package.nix
index ae4321b36437..499f2e357423 100644
--- a/pkgs/by-name/ke/keyleds/package.nix
+++ b/pkgs/by-name/ke/keyleds/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation {
   pname = "keyleds";
-  version = "unstable-2021-04-08";
+  version = "1.1.1-unstable-2021-03-27";
 
   src = fetchFromGitHub {
     owner = "keyleds";

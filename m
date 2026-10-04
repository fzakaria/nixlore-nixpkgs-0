From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemonade: fix invalid unstable version scheme
Date: Sun, 04 Oct 2026 14:22:57 +0000
Message-ID: <570159.patch.fad7e697898c@nixpkgs.nixlore.dev>
In-Reply-To: <570159@nixpkgs.nixlore.dev>
References: <570159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570159/commits/fad7e697898c7d0cc121170d7cf016bfe69bdecd
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/le/lemonade/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lemonade/package.nix b/pkgs/by-name/le/lemonade/package.nix
index 7cddb46ba113..69cada15b627 100644
--- a/pkgs/by-name/le/lemonade/package.nix
+++ b/pkgs/by-name/le/lemonade/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule {
   pname = "lemonade";
-  version = "unstable-2021-06-18";
+  version = "1.1.1-unstable-2021-06-18";
 
   src = fetchFromGitHub {
     owner = "lemonade-command";

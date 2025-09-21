From: "Alice Jacka" <jacka.alice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beszel: 0.12.3 -> 0.12.9
Date: Sun, 21 Sep 2025 11:22:26 +0000
Message-ID: <444939.patch.d92cf3ac1c06@nixpkgs.nixlore.dev>
In-Reply-To: <444939@nixpkgs.nixlore.dev>
References: <444939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444939/commits/d92cf3ac1c06e7c54202c9ee58b3329ed1f6aa7f
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/henrygd/beszel/releases/tag/v0.12.4
https://github.com/henrygd/beszel/releases/tag/v0.12.5
https://github.com/henrygd/beszel/releases/tag/v0.12.6
https://github.com/henrygd/beszel/releases/tag/v0.12.7
https://github.com/henrygd/beszel/releases/tag/v0.12.8
https://github.com/henrygd/beszel/releases/tag/v0.12.9
---
 pkgs/by-name/be/beszel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
index 628592190f4d..e0ad7049c880 100644
--- a/pkgs/by-name/be/beszel/package.nix
+++ b/pkgs/by-name/be/beszel/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule rec {
   pname = "beszel";
-  version = "0.12.3";
+  version = "0.12.9";
 
   src = fetchFromGitHub {
     owner = "henrygd";

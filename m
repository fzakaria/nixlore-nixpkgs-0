From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alterx: adjust meta
Date: Thu, 11 Dec 2025 21:07:07 +0000
Message-ID: <469973.patch.9af7f05e5dac@nixpkgs.nixlore.dev>
In-Reply-To: <469973@nixpkgs.nixlore.dev>
References: <469973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469973/commits/9af7f05e5dac5e3d9199c89758eb58f53001a703
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alterx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alterx/package.nix b/pkgs/by-name/al/alterx/package.nix
index ed3fec286e6b..b805e741f612 100644
--- a/pkgs/by-name/al/alterx/package.nix
+++ b/pkgs/by-name/al/alterx/package.nix
@@ -19,10 +19,10 @@ buildGoModule rec {
 
   meta = {
     description = "Fast and customizable subdomain wordlist generator using DSL";
-    mainProgram = "alterx";
     homepage = "https://github.com/projectdiscovery/alterx";
-    changelog = "https://github.com/projectdiscovery/alterx/releases/tag/v${version}";
+    changelog = "https://github.com/projectdiscovery/alterx/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "alterx";
   };
 }

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-token: 2.0.9 -> 2.0.10
Date: Tue, 31 Mar 2026 23:16:36 +0000
Message-ID: <505486.patch.5b5482496b66@nixpkgs.nixlore.dev>
In-Reply-To: <505486@nixpkgs.nixlore.dev>
References: <505486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505486/commits/5b5482496b66e4b13bc6ee6becec6b95eb140438
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-token/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh-token/package.nix b/pkgs/by-name/gh/gh-token/package.nix
index 10b63dd5389f..05a0728f0442 100644
--- a/pkgs/by-name/gh/gh-token/package.nix
+++ b/pkgs/by-name/gh/gh-token/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "gh-token";
-  version = "2.0.9";
+  version = "2.0.10";
 
   src = fetchFromGitHub {
     owner = "Link-";
     repo = "gh-token";
     rev = "v${version}";
-    hash = "sha256-ff3Dzajh/7p0yNSKCHJzJcqkTpf09zuZ6Hp0ygDv6o0=";
+    hash = "sha256-pjOGEd2c2yRua3qOTEKuTg89YbVBTAIvvZ/Rd8NFesI=";
   };
 
   vendorHash = "sha256-brAFqWdvaJwURdWb9m8x21nhuXeRxIJX6FsUfGiFIWQ=";

From: "Joao Sa" <joao.sa@sendwave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jira-cli-go: 1.6.0 -> 1.7.0
Date: Fri, 05 Sep 2025 16:06:58 +0000
Message-ID: <440461.patch.298f65b794ac@nixpkgs.nixlore.dev>
In-Reply-To: <440461@nixpkgs.nixlore.dev>
References: <440461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440461/commits/298f65b794ac33cb829b1d6aad646e28fd69b013
X-GitHub-Login: joaomsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jira-cli-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jira-cli-go/package.nix b/pkgs/by-name/ji/jira-cli-go/package.nix
index a5cc5c1e27a1..e291dd7eb06d 100644
--- a/pkgs/by-name/ji/jira-cli-go/package.nix
+++ b/pkgs/by-name/ji/jira-cli-go/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule rec {
   pname = "jira-cli-go";
-  version = "1.6.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "ankitpokhrel";
     repo = "jira-cli";
     tag = "v${version}";
-    hash = "sha256-+7R0yf7YVUnJErvhDm6dVskAJdyd7DHM0JJ6V9gzj/Q=";
+    hash = "sha256-NJXLB2N8Kc8Ow6kb2EtPSG+iZ7O4yrhAMi3NFrUuocA=";
   };
 
   vendorHash = "sha256-cl+Sfi9WSPy8qOtB13rRiKtQdDC+HC0+FMKpsWbtU2w=";

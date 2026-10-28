From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-ethereum: 1.17.8 -> 1.17.10
Date: Wed, 28 Oct 2026 00:43:51 +0000
Message-ID: <579867.patch.45f05bc37fc2@nixpkgs.nixlore.dev>
In-Reply-To: <579867@nixpkgs.nixlore.dev>
References: <579867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579867/commits/45f05bc37fc224b5e42fcc76c60e1c576c3c6390
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-ethereum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-ethereum/package.nix b/pkgs/by-name/go/go-ethereum/package.nix
index 2bc9888f7524..fe087b0a8714 100644
--- a/pkgs/by-name/go/go-ethereum/package.nix
+++ b/pkgs/by-name/go/go-ethereum/package.nix
@@ -12,17 +12,17 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "go-ethereum";
-  version = "1.17.8";
+  version = "1.17.10";
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "go-ethereum";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Ev+Sb4YehsdrcYrnStmTk+jeh9idoUTLi+M3f4RERSg=";
+    hash = "sha256-ER95dQDnrSRq8lbno+nZzHSlDfhKc5EVZOODbsSiAZU=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-ExyJ/GTzhN2YxEmUZGYd6dZst1eSPV1VvZkNaxpG9ro=";
+  vendorHash = "sha256-4Xi/33CwGfiikbv0yxcpM36VFGqcRLWXZjl6k0ILhRg=";
 
   doCheck = false;
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-ethereum: 1.17.10 -> 1.17.11
Date: Thu, 03 Dec 2026 07:40:51 +0000
Message-ID: <596940.patch.d78148662451@nixpkgs.nixlore.dev>
In-Reply-To: <596940@nixpkgs.nixlore.dev>
References: <596940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596940/commits/d7814866245112dc4d6157bb2be8948ee9e30ca4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-ethereum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-ethereum/package.nix b/pkgs/by-name/go/go-ethereum/package.nix
index fe087b0a8714..d933abd79605 100644
--- a/pkgs/by-name/go/go-ethereum/package.nix
+++ b/pkgs/by-name/go/go-ethereum/package.nix
@@ -12,17 +12,17 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "go-ethereum";
-  version = "1.17.10";
+  version = "1.17.11";
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "go-ethereum";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ER95dQDnrSRq8lbno+nZzHSlDfhKc5EVZOODbsSiAZU=";
+    hash = "sha256-0RFIawnGas1UUgZ6PlLAuQ4fnKuzuh+hoUBbsqjlfRc=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-4Xi/33CwGfiikbv0yxcpM36VFGqcRLWXZjl6k0ILhRg=";
+  vendorHash = "sha256-OUrjDuHqAReKTue35JXOfAx/y8cTEvQSXSrhuGSADnE=";
 
   doCheck = false;
 

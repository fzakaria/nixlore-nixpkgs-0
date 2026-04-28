From: "Timo Riski" <git@timoriski.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim: 9.2.0340 -> 9.2.0341
Date: Tue, 28 Apr 2026 18:38:56 +0000
Message-ID: <514503.patch.675c7db01fd7@nixpkgs.nixlore.dev>
In-Reply-To: <514503@nixpkgs.nixlore.dev>
References: <514503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514503/commits/675c7db01fd74472090d6e99a3961acd78d8e1e5
X-GitHub-Login: rriski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index 89e564a2118c..cf4dd255e302 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -4,7 +4,7 @@
   stdenv,
 }:
 rec {
-  version = "9.2.0340";
+  version = "9.2.0341";
 
   outputs = [
     "out"

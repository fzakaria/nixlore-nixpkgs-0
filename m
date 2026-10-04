From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/38] php86Extensions.grpc: mark broken
Date: Sun, 04 Oct 2026 22:07:55 +0000
Message-ID: <570303.patch.df71966a0495@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/df71966a0495ea0d0b5a1f3ffc047e1072eafc4e
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 626f5e66d7883d6e9240f2d4821d47a4f5f351da)
---
 pkgs/development/php-packages/grpc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/grpc/default.nix b/pkgs/development/php-packages/grpc/default.nix
index 25b9b57057e4..fc6994bb6b75 100644
--- a/pkgs/development/php-packages/grpc/default.nix
+++ b/pkgs/development/php-packages/grpc/default.nix
@@ -23,6 +23,7 @@ buildPecl {
   doCheck = true;
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     description = "High performance, open source, general RPC framework that puts mobile and HTTP/2 first";
     homepage = "https://github.com/grpc/grpc/tree/master/src/php/ext/grpc";
     license = lib.licenses.asl20;

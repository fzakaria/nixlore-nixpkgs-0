From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightning-loop: 0.35.0 -> 0.35.2
Date: Sat, 24 Oct 2026 01:27:01 +0000
Message-ID: <578125.patch.4ab825f7c876@nixpkgs.nixlore.dev>
In-Reply-To: <578125@nixpkgs.nixlore.dev>
References: <578125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578125/commits/4ab825f7c876937fe5ac7ba4dc3c166c9210e687
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-loop/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/lightning-loop/package.nix b/pkgs/by-name/li/lightning-loop/package.nix
index f094c19807a9..0a8de53b4a7d 100644
--- a/pkgs/by-name/li/lightning-loop/package.nix
+++ b/pkgs/by-name/li/lightning-loop/package.nix
@@ -1,22 +1,22 @@
 {
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   lib,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "lightning-loop";
-  version = "0.35.0-beta";
+  version = "0.35.2-beta";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "loop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-HPYL+89XQ21tWTm8BEKi+6rplQIy2nmBwTOUDZPnuRA=";
+    hash = "sha256-R/h7ppPcwMyk5j2z74tiXVpvxgNKuttWK5D97aViY1U=";
   };
 
-  vendorHash = "sha256-gD1ElkrNND51Twtl30esW6iwtnIoTpq9r6Z2gm1RmA8=";
+  vendorHash = "sha256-LoOSrpkoJpsD9llyM7ItflGJJqMqCHuM09E1nuKvHyw=";
 
   subPackages = [
     "cmd/loop"

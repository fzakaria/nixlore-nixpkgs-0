From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updfparser: set pname
Date: Sun, 01 Feb 2026 12:05:39 +0000
Message-ID: <485914.patch.b7ed6374c29d@nixpkgs.nixlore.dev>
In-Reply-To: <485914@nixpkgs.nixlore.dev>
References: <485914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485914/commits/b7ed6374c29df387b2d6f5b542ff1ccc287f8356
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/updfparser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/updfparser/package.nix b/pkgs/by-name/up/updfparser/package.nix
index 46701af4d0f0..c97f86ace850 100644
--- a/pkgs/by-name/up/updfparser/package.nix
+++ b/pkgs/by-name/up/updfparser/package.nix
@@ -5,7 +5,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  name = "updfparser";
+  pname = "updfparser";
   version = "0-unstable-2024-03-24";
   rev = "6060d123441a06df699eb275ae5ffdd50409b8f3";
 

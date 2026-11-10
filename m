From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comrade: 0.3.1 -> 0.3.4
Date: Tue, 10 Nov 2026 17:51:53 +0000
Message-ID: <586287.patch.f1ec6cb124f9@nixpkgs.nixlore.dev>
In-Reply-To: <586287@nixpkgs.nixlore.dev>
References: <586287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586287/commits/f1ec6cb124f93237c44a5269449692494bb36ce5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comrade/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/comrade/package.nix b/pkgs/by-name/co/comrade/package.nix
index 7fa59c4b7b19..f7076881c372 100644
--- a/pkgs/by-name/co/comrade/package.nix
+++ b/pkgs/by-name/co/comrade/package.nix
@@ -15,14 +15,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "comrade";
-  version = "0.3.1";
+  version = "0.3.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dangowrt";
     repo = "comrade";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3eIqYiiiGMyvCxHJuWPLUaqZfP/9UQhpIk51KwHxml0=";
+    hash = "sha256-ZJ4XMW07NeJ94W1navhkZyG/u0H1g8fLhUcHWQPQVCU=";
   };
 
   strictDeps = true;

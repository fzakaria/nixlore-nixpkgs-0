From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blightmud: 5.7.0 -> 5.7.1
Date: Thu, 19 Nov 2026 09:21:27 +0000
Message-ID: <590297.patch.4b1f84d30bad@nixpkgs.nixlore.dev>
In-Reply-To: <590297@nixpkgs.nixlore.dev>
References: <590297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590297/commits/4b1f84d30bad12d583e91c9e5ca57df7df42c619
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bl/blightmud/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blightmud/package.nix b/pkgs/by-name/bl/blightmud/package.nix
index b8d3eaf097de..4fd3ebedb8ad 100644
--- a/pkgs/by-name/bl/blightmud/package.nix
+++ b/pkgs/by-name/bl/blightmud/package.nix
@@ -13,13 +13,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "blightmud";
-  version = "5.7.0";
+  version = "5.7.1";
 
   src = fetchFromGitHub {
     owner = "blightmud";
     repo = "blightmud";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M+tbV8zuwnwwv335ljKIq0UIsSkb4SQnJnOtOhL25N8=";
+    hash = "sha256-8NVxCu/QgZyiZC6toi6DUMY2ugb20pUvzHievWFVgzw=";
   };
 
   cargoHash = "sha256-EWI+k+q8JdyZDw+k2pM1mRkfBDQH0IsuzgrTECLrHt0=";

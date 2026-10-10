From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tio: use Lua 5.5
Date: Sat, 10 Oct 2026 14:39:44 +0000
Message-ID: <572513.patch.298a7f47298d@nixpkgs.nixlore.dev>
In-Reply-To: <572513@nixpkgs.nixlore.dev>
References: <572513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572513/commits/298a7f47298d2fa5f4a59d0ff9c1d85fe4749cb6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select Lua 5.5 explicitly for the packaged scripting runtime instead of
Lua 5.2.

Assisted-by: Codex (GPT-6.1-Sol)
---
 pkgs/by-name/ti/tio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tio/package.nix b/pkgs/by-name/ti/tio/package.nix
index c88e09a2e43e..f29189450d9d 100644
--- a/pkgs/by-name/ti/tio/package.nix
+++ b/pkgs/by-name/ti/tio/package.nix
@@ -7,11 +7,11 @@
   pkg-config,
   glib,
   inih,
-  lua5_2_compat,
+  lua5_5,
   bash-completion,
 }:
 let
-  lua = lua5_2_compat;
+  lua = lua5_5;
 in
 
 stdenv.mkDerivation (finalAttrs: {

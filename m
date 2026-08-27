From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] gobuster: buildGo125Module -> buildGoModule
Date: Thu, 27 Aug 2026 19:19:22 +0000
Message-ID: <557134.patch.2ae4730aae02@nixpkgs.nixlore.dev>
In-Reply-To: <557134@nixpkgs.nixlore.dev>
References: <557134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557134/commits/2ae4730aae02e80ea3a51d3e5393034efe18c852
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gobuster appears to build fine with this unpinned. originally pinned in
de007689db9da41427b440ba6b52ac3b1f38828d, though we can't entirely tell
why.
---
 pkgs/by-name/go/gobuster/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gobuster/package.nix b/pkgs/by-name/go/gobuster/package.nix
index 7ffbe56e698e..0588ab19d823 100644
--- a/pkgs/by-name/go/gobuster/package.nix
+++ b/pkgs/by-name/go/gobuster/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  buildGo125Module,
+  buildGoModule,
   fetchFromGitHub,
 }:
 
-buildGo125Module rec {
+buildGoModule rec {
   pname = "gobuster";
   version = "3.8.2";
 

From: "afresquet" <29437693+afresquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insomnia: 13.0.0 -> 13.3.1
Date: Tue, 20 Oct 2026 13:54:21 +0000
Message-ID: <576416.patch.bf3bba8c2361@nixpkgs.nixlore.dev>
In-Reply-To: <576416@nixpkgs.nixlore.dev>
References: <576416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576416/commits/bf3bba8c236169e9b7c9d21c7375b1c132495d6c
X-GitHub-Login: afresquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Kong/insomnia/releases/tag/core@13.3.1
---
 pkgs/by-name/in/insomnia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/insomnia/package.nix b/pkgs/by-name/in/insomnia/package.nix
index 1292d46639cc..cf6600dce61c 100644
--- a/pkgs/by-name/in/insomnia/package.nix
+++ b/pkgs/by-name/in/insomnia/package.nix
@@ -7,18 +7,18 @@
 }:
 let
   pname = "insomnia";
-  version = "13.0.0";
+  version = "13.3.1";
 
   src =
     fetchurl
       {
         aarch64-darwin = {
           url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.dmg";
-          hash = "sha256-sPl7KXC8Z13LFZvxuKg02iDbtrCxn//Yrr8AOOf3VD4=";
+          hash = "sha256-rW5iYPCDFi5h6Hm5nyfWm5NK482/aBfdsoSs2KQwJlA=";
         };
         x86_64-linux = {
           url = "https://github.com/Kong/insomnia/releases/download/core%40${version}/Insomnia.Core-${version}.AppImage";
-          hash = "sha256-PlcKBQnkmgU/SsLRKX7ohrGHm7B4hK9FMkplwlbFolI=";
+          hash = "sha256-zKrbI9XAvi3euBeGXaGn+8NC2epm76m5RD+BCARBJdY=";
         };
       }
       .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");

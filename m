From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grok-build: 1.0.92 -> 1.0.104
Date: Sat, 05 Dec 2026 20:03:47 +0000
Message-ID: <598085.patch.dc56524e6e31@nixpkgs.nixlore.dev>
In-Reply-To: <598085@nixpkgs.nixlore.dev>
References: <598085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598085/commits/dc56524e6e31e4af72c866024aeaac081818e8e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grok-build/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grok-build/package.nix b/pkgs/by-name/gr/grok-build/package.nix
index 6f9ed572e93c..3c7c0bf4ff76 100644
--- a/pkgs/by-name/gr/grok-build/package.nix
+++ b/pkgs/by-name/gr/grok-build/package.nix
@@ -10,7 +10,7 @@
   grok-build,
 }:
 let
-  version = "1.0.92";
+  version = "1.0.104";
 
   throwSystem = throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}";
 
@@ -26,9 +26,9 @@ let
       url = "https://x.ai/cli/grok-${version}-${upstreamPlatform}";
       hash =
         {
-          x86_64-linux = "sha256-rdTSAdvywL1gd6Nv61WnaTneMLrkjbsG8WsjB9OM6ss=";
-          aarch64-linux = "sha256-jHTx3GzcG+//a5+q2ga+xM9nWdBPKmDNwo7OX/aWtE8=";
-          aarch64-darwin = "sha256-i19nsk8syaQ0HY4ut/Z+MijX1kftBHUqT5MvcTPlqwg=";
+          x86_64-linux = "sha256-BNHWGSw+nw864bZGREMJ155vqewCu8x7pX84S40EBrE=";
+          aarch64-linux = "sha256-ABwODhyv5Z7rwQ/uBwA37+PfK5ZITlDlAmccf1qIOR0=";
+          aarch64-darwin = "sha256-x+Qc+hf/RrxwmOUstfgg+ym6xI6OmbWrokXaHtx6Shs=";
         }
         .${system};
     }

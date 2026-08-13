From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngrok: 3.39.9 -> 3.39.11
Date: Thu, 13 Aug 2026 12:07:07 +0000
Message-ID: <552269.patch.b9a50e74b10a@nixpkgs.nixlore.dev>
In-Reply-To: <552269@nixpkgs.nixlore.dev>
References: <552269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552269/commits/b9a50e74b10a46a6f28b855c175758a1c8b760e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrok/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ng/ngrok/package.nix b/pkgs/by-name/ng/ngrok/package.nix
index 6bf1f1646a36..dfaebf623f73 100644
--- a/pkgs/by-name/ng/ngrok/package.nix
+++ b/pkgs/by-name/ng/ngrok/package.nix
@@ -6,23 +6,23 @@
 }:
 
 let
-  version = "3.39.9";
+  version = "3.39.11";
   sources = {
     i686-linux = fetchurl {
-      url = "https://bin.ngrok.com/a/hFGVDX3b1g9/ngrok-v3-3.39.9-linux-386";
-      hash = "sha256-D4OW6ByClQBO1YtBgydamen19DM5KXsqsgDU954Xtg8=";
+      url = "https://bin.ngrok.com/a/giK691VJU4P/ngrok-v3-3.39.11-linux-386";
+      hash = "sha256-s/oFlg/S6cAfokexVKWHUXtcmycnT1uMVzIRvYrdr0g=";
     };
     x86_64-linux = fetchurl {
       url = "https://bin.ngrok.com/a/58nxNCjvFS5/ngrok-v3-3.39.9-linux-amd64";
       hash = "sha256-0mw/peLKVlzudwAekqGUDr7Lzwz54vitQxmkKaqhvz8=";
     };
     aarch64-linux = fetchurl {
-      url = "https://bin.ngrok.com/a/7VJKVAoYV2h/ngrok-v3-3.39.9-linux-arm64";
-      hash = "sha256-FEpZp6Fq02eH57VKa/5qdpuCcAECqavtOzdO5Q3eYXk=";
+      url = "https://bin.ngrok.com/a/hqSwTx7kQJX/ngrok-v3-3.39.11-linux-arm64";
+      hash = "sha256-NcMf7jdsZ0Txcw2klPCsFmyH5JdBhns9wreddlwT9X0=";
     };
     aarch64-darwin = fetchurl {
-      url = "https://bin.ngrok.com/a/j4HD3vGPY91/ngrok-v3-3.39.9-darwin-arm64";
-      hash = "sha256-DsgC5RJWa67rcOdkgwtB737uSnywdAfSCYvjtY1tojY=";
+      url = "https://bin.ngrok.com/a/2XxCp7ATrBc/ngrok-v3-3.39.11-darwin-arm64";
+      hash = "sha256-6jpXBgS9Fh0AunNYr0rS1rCsTIQhwX/AEGtSfe/7yI8=";
     };
   };
 in

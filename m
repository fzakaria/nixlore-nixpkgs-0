From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-ddns: 1.16.2 -> 1.18.0
Date: Tue, 10 Nov 2026 23:08:30 +0000
Message-ID: <586453.patch.cde59376bd25@nixpkgs.nixlore.dev>
In-Reply-To: <586453@nixpkgs.nixlore.dev>
References: <586453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586453/commits/cde59376bd2567be39f9b272bc54ecbe79d82f1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflare-ddns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflare-ddns/package.nix b/pkgs/by-name/cl/cloudflare-ddns/package.nix
index 440f69f5c7b7..aa68fe357d5b 100644
--- a/pkgs/by-name/cl/cloudflare-ddns/package.nix
+++ b/pkgs/by-name/cl/cloudflare-ddns/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "cloudflare-ddns";
-  version = "1.16.2";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "favonia";
     repo = "cloudflare-ddns";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oQNOYGn3BTVN2EI83cIVYKwtT/Fm8Nf2CXnP1oREVQ0=";
+    hash = "sha256-V/5aAO6P4wU5eJXnMk59OqiCNa6NsjTEsJKzr8TP9tg=";
   };
 
-  vendorHash = "sha256-JSd5daOIWblugMq7zmeNEdBiX6cMgNyib4SkCus6yJQ=";
+  vendorHash = "sha256-vq8iavsJFk3Eu1mwyeJLtWSXV8pbeqMnbO/UL/8Af4A=";
 
   subPackages = [
     "cmd/ddns"

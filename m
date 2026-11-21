From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: fix hash
Date: Sat, 21 Nov 2026 17:53:24 +0000
Message-ID: <591389.patch.e8e869c97e89@nixpkgs.nixlore.dev>
In-Reply-To: <591389@nixpkgs.nixlore.dev>
References: <591389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591389/commits/e8e869c97e8933b38d71802144a01bc28ba04895
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e921ee11d16d64ee9b1b103c84c14cd3921f672)
---
 pkgs/by-name/wi/wireshark/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wireshark/package.nix b/pkgs/by-name/wi/wireshark/package.nix
index 09509eb4e535..c0b7861c7822 100644
--- a/pkgs/by-name/wi/wireshark/package.nix
+++ b/pkgs/by-name/wi/wireshark/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "wireshark";
     owner = "wireshark";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AMI36rWrGCg7dnC+Qi1YQoMqW/uprFBAGX5krG56HNw=";
+    hash = "sha256-kTtrizE6WExIKlX3wEbYJ11ebV1olj5tpipjaoSrxaA=";
   };
 
   patches = [

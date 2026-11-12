From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: fix hash
Date: Thu, 12 Nov 2026 11:35:44 +0000
Message-ID: <587147.patch.5e921ee11d16@nixpkgs.nixlore.dev>
In-Reply-To: <587147@nixpkgs.nixlore.dev>
References: <587147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587147/commits/5e921ee11d16d64ee9b1b103c84c14cd3921f672
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireshark/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wireshark/package.nix b/pkgs/by-name/wi/wireshark/package.nix
index 4aee2628e423..2f9a1e15f0e4 100644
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

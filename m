From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] stp: fix update script
Date: Mon, 24 Nov 2025 19:05:38 +0000
Message-ID: <464656.patch.83e57c40492f@nixpkgs.nixlore.dev>
In-Reply-To: <464656@nixpkgs.nixlore.dev>
References: <464656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464656/commits/83e57c40492ffb978612f8cebd14e82c46049427
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stp/package.nix b/pkgs/by-name/st/stp/package.nix
index f6b63167cbd8..d9b8fe7922fe 100644
--- a/pkgs/by-name/st/stp/package.nix
+++ b/pkgs/by-name/st/stp/package.nix
@@ -167,7 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "^v(2\\.3\\.[0-9]+)$"
+        "^(2\\.3\\.[0-9]+)$"
       ];
     };
   };

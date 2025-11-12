From: "trim21" <i@trim21.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix
Date: Wed, 12 Nov 2025 17:25:03 +0000
Message-ID: <460986.patch.9c8b0a654b60@nixpkgs.nixlore.dev>
In-Reply-To: <460986@nixpkgs.nixlore.dev>
References: <460986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460986/commits/9c8b0a654b6066becb42da1180bda4099f982fd5
X-GitHub-Login: trim21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/seaweedfs/package.nix b/pkgs/by-name/se/seaweedfs/package.nix
index 684d99612a79..a0877c2ddd36 100644
--- a/pkgs/by-name/se/seaweedfs/package.nix
+++ b/pkgs/by-name/se/seaweedfs/package.nix
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "seaweedfs";
     repo = "seaweedfs";
-    tag = finalAttrs.version;
+    tag = version;
     hash = "sha256-h8pyjC/hbKfvt4hEKuq0v5osLMWNU+6mYqFGqsZFqXs=";
   };
 

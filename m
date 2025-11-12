From: "trim21" <i@trim21.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] upgrade seaweedfs to 4.00
Date: Wed, 12 Nov 2025 17:25:02 +0000
Message-ID: <460986.patch.f1b6885cf10d@nixpkgs.nixlore.dev>
In-Reply-To: <460986@nixpkgs.nixlore.dev>
References: <460986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460986/commits/f1b6885cf10da94d1a6392cfb14a057a18861a79
X-GitHub-Login: trim21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/seaweedfs/package.nix b/pkgs/by-name/se/seaweedfs/package.nix
index 657e512b5a20..684d99612a79 100644
--- a/pkgs/by-name/se/seaweedfs/package.nix
+++ b/pkgs/by-name/se/seaweedfs/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "seaweedfs";
-  version = "3.97";
+  version = "4.00";
 
   src = fetchFromGitHub {
     owner = "seaweedfs";

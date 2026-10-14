From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-gopass: 1.17.3 -> 1.17.4
Date: Wed, 14 Oct 2026 05:29:28 +0000
Message-ID: <573896.patch.919639e90e71@nixpkgs.nixlore.dev>
In-Reply-To: <573896@nixpkgs.nixlore.dev>
References: <573896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573896/commits/919639e90e71b30e65a6813f9e90996a6f7aa628
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-gopass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-credential-gopass/package.nix b/pkgs/by-name/gi/git-credential-gopass/package.nix
index ba59675c1cb3..bdcf2f20ea59 100644
--- a/pkgs/by-name/gi/git-credential-gopass/package.nix
+++ b/pkgs/by-name/gi/git-credential-gopass/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-credential-gopass";
-  version = "1.17.3";
+  version = "1.17.4";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "git-credential-gopass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aVH4C8KVJusUxgU+EtQSdlV432y2fB6M215i1jHzY70=";
+    hash = "sha256-j0+3hztJUl2OQM7TCZdIjh7afnXDPf2GMvdldW0WxCM=";
   };
 
-  vendorHash = "sha256-vjKqYKycTcal6YQG1kFPvWVxZGfnatB3UzkW9uIUOWM=";
+  vendorHash = "sha256-8HCGjlyrvb9ivqDNIVoW5GifHfleyxWL6oDwP0+31K8=";
 
   subPackages = [ "." ];
 

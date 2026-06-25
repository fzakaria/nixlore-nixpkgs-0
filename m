From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kluctl: 2.27.0 -> 2.28.2
Date: Thu, 25 Jun 2026 14:20:40 +0000
Message-ID: <535289.patch.28027ad48ee0@nixpkgs.nixlore.dev>
In-Reply-To: <535289@nixpkgs.nixlore.dev>
References: <535289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535289/commits/28027ad48ee07aab54a59d33d94479324af503e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/kluctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kl/kluctl/package.nix b/pkgs/by-name/kl/kluctl/package.nix
index c18d75d1619a..932608d5e782 100644
--- a/pkgs/by-name/kl/kluctl/package.nix
+++ b/pkgs/by-name/kl/kluctl/package.nix
@@ -12,18 +12,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "kluctl";
-  version = "2.27.0";
+  version = "2.28.2";
 
   src = fetchFromGitHub {
     owner = "kluctl";
     repo = "kluctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m/bfZb+sp0gqxfMdBr/gAOxfYHdrPwKRcJAqprkAkQE=";
+    hash = "sha256-Adh2n8aE+DEBY1MC4laVPDdr5dq6FKSMEFLjbs74D4c=";
   };
 
   subPackages = [ "cmd" ];
 
-  vendorHash = "sha256-TKMMMZ+8bv5kKgrHIp3CXmt4tpi5VejPpXv/oiX4M3c=";
+  vendorHash = "sha256-cQJRU3vL5wJ0dgYMtN4qFdvJyp367I4N7GM6PhRvW0I=";
 
   ldflags = [
     "-s"

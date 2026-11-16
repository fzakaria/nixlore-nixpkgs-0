From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfssl: 1.6.5 -> 1.7.2
Date: Mon, 16 Nov 2026 22:15:20 +0000
Message-ID: <589204.patch.a7da8087d519@nixpkgs.nixlore.dev>
In-Reply-To: <589204@nixpkgs.nixlore.dev>
References: <589204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589204/commits/a7da8087d51977a88c174185f30993b0ef14c629
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfssl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfssl/package.nix b/pkgs/by-name/cf/cfssl/package.nix
index 4a14414cb6de..f72574135b8a 100644
--- a/pkgs/by-name/cf/cfssl/package.nix
+++ b/pkgs/by-name/cf/cfssl/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "cfssl";
-  version = "1.6.5";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "cfssl";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Xczpv6tLJiy2dXoGJ0QUmXwOn0p6S+lm2oz61oytQec=";
+    sha256 = "sha256-zieA/+YcRN6a2UMXIxd67HF1LFqb4PEH+FxwgyAJin0=";
   };
 
   subPackages = [

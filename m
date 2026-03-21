From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! pulumi-terraform-bridge: init at 3.135.0
Date: Sat, 21 Mar 2026 15:22:19 +0000
Message-ID: <501970.patch.dfd576c5e07e@nixpkgs.nixlore.dev>
In-Reply-To: <501970@nixpkgs.nixlore.dev>
References: <501970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501970/commits/dfd576c5e07eda1e4cf0fb3178ab58f36b251992
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi-terraform-bridge/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pu/pulumi-terraform-bridge/package.nix b/pkgs/by-name/pu/pulumi-terraform-bridge/package.nix
index b7ab68b27d2d..370ceb5254ac 100644
--- a/pkgs/by-name/pu/pulumi-terraform-bridge/package.nix
+++ b/pkgs/by-name/pu/pulumi-terraform-bridge/package.nix
@@ -6,6 +6,7 @@
 buildGoModule rec {
   pname = "pulumi-terraform-bridge";
   version = "3.135.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pulumi";

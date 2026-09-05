From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] credhub-cli: 2.9.60 -> 2.9.64
Date: Sat, 05 Sep 2026 00:38:38 +0000
Message-ID: <560061.patch.fba1defc1c49@nixpkgs.nixlore.dev>
In-Reply-To: <560061@nixpkgs.nixlore.dev>
References: <560061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560061/commits/fba1defc1c49ebe2ce23ff491a80c1309111facb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/credhub-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/credhub-cli/package.nix b/pkgs/by-name/cr/credhub-cli/package.nix
index 729b14fc6464..f24c07c31e4d 100644
--- a/pkgs/by-name/cr/credhub-cli/package.nix
+++ b/pkgs/by-name/cr/credhub-cli/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "credhub-cli";
-  version = "2.9.60";
+  version = "2.9.64";
 
   src = fetchFromGitHub {
     owner = "cloudfoundry";
     repo = "credhub-cli";
     rev = finalAttrs.version;
-    sha256 = "sha256-sus0jCdRj9ZwDeAGgw85tJkWC4UAZQPzonAjUvY3sfs=";
+    sha256 = "sha256-HtLvEGo1M0OUAUXCTG9akrlYUjPkMhE/c42h1CHEnZM=";
   };
 
   # these tests require network access that we're not going to give them

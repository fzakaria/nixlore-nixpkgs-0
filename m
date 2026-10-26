From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] natscli: 0.5.0 -> 0.5.1
Date: Mon, 26 Oct 2026 20:06:17 +0000
Message-ID: <579372.patch.cc4215c42c74@nixpkgs.nixlore.dev>
In-Reply-To: <579372@nixpkgs.nixlore.dev>
References: <579372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579372/commits/cc4215c42c74163aa140a8658c44581b15b57c54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/natscli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/natscli/package.nix b/pkgs/by-name/na/natscli/package.nix
index 92c59af98a56..d7359f4ba19e 100644
--- a/pkgs/by-name/na/natscli/package.nix
+++ b/pkgs/by-name/na/natscli/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "natscli";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "nats-io";
     repo = "natscli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+kIxOlrXi2aKy4bfDzdeVVyRZwbimQubxDAPqWWua04=";
+    hash = "sha256-DQqCux+kKIgLGhEiViYqRBaoEs1R4082i7AU0ecyLgM=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-eJ//34o+bHRLYxukPJsOK9VspeMDBHeiz2nB2GQLQD0=";
+  vendorHash = "sha256-mnOPjXTUD45hcwdczSWyrsm2fiXP+enHZrN1VP9amuw=";
 
   subPackages = [ "nats" ];
 

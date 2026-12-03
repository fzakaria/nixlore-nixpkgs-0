From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stackit-cli: 0.78.0 -> 0.78.1
Date: Thu, 03 Dec 2026 19:09:48 +0000
Message-ID: <597172.patch.e544350e4894@nixpkgs.nixlore.dev>
In-Reply-To: <597172@nixpkgs.nixlore.dev>
References: <597172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597172/commits/e544350e48941331be001c8ed01f5ed80cbd774b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stackit-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stackit-cli/package.nix b/pkgs/by-name/st/stackit-cli/package.nix
index f3003637f7c6..5a83269a9efe 100644
--- a/pkgs/by-name/st/stackit-cli/package.nix
+++ b/pkgs/by-name/st/stackit-cli/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "stackit-cli";
-  version = "0.78.0";
+  version = "0.78.1";
 
   src = fetchFromGitHub {
     owner = "stackitcloud";
     repo = "stackit-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-YRwuLB2rm9SUzt/bt7ahmCU9IGrsntOHlvVPz3+BMxg=";
+    hash = "sha256-x2BU3PvnAOuHLMgC8LEkN1I+qqsSaa5lwCsgZ1AXYeY=";
   };
 
-  vendorHash = "sha256-Ecrqe7dJqOVrVj7N1xELLZufWnsDKxJWSchigtwQJEc=";
+  vendorHash = "sha256-sq+Bqh6w9yPj732aXUPsf4hkb5IvvVUUF4DSQ+AXMyY=";
 
   subPackages = [ "." ];
 

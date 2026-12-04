From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matterircd: 0.35.0 -> 0.36.0
Date: Fri, 04 Dec 2026 02:31:58 +0000
Message-ID: <597301.patch.27f7847b83ea@nixpkgs.nixlore.dev>
In-Reply-To: <597301@nixpkgs.nixlore.dev>
References: <597301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597301/commits/27f7847b83ea96a611e75ad2edd1c0ea92e93406
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matterircd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matterircd/package.nix b/pkgs/by-name/ma/matterircd/package.nix
index 9e0cda976c47..4245ee3c7496 100644
--- a/pkgs/by-name/ma/matterircd/package.nix
+++ b/pkgs/by-name/ma/matterircd/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "matterircd";
-  version = "0.35.0";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner = "42wim";
     repo = "matterircd";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-W1d21/fqe4eUaKEV0Ltt4lCsXnGrCZ60FaPZAaN7izU=";
+    sha256 = "sha256-5GSCUhJ6cnqNHB1kZuu20byfvPLfkFbZ6vgC3p8Xdy0=";
   };
 
   vendorHash = null;

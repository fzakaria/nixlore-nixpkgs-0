From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaniko: 1.25.20 -> 1.25.22
Date: Wed, 11 Nov 2026 12:04:40 +0000
Message-ID: <586690.patch.045bf8574d3f@nixpkgs.nixlore.dev>
In-Reply-To: <586690@nixpkgs.nixlore.dev>
References: <586690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586690/commits/045bf8574d3f85b1eb528a98e1efde062b770a03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaniko/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kaniko/package.nix b/pkgs/by-name/ka/kaniko/package.nix
index 56bf94ff189a..e2223bcc4409 100644
--- a/pkgs/by-name/ka/kaniko/package.nix
+++ b/pkgs/by-name/ka/kaniko/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kaniko";
-  version = "1.25.20";
+  version = "1.25.22";
 
   src = fetchFromGitHub {
     owner = "chainguard-forks";
     repo = "kaniko";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Z2k5jx7FU1Zv3uSg7pMIn992eP4SOzg6TCJ3uvzaCxQ=";
+    hash = "sha256-pwZMHTH5HL3bZacR7u3MEynwQQne+hM0L6qTFXyXnLM=";
   };
 
   vendorHash = null;

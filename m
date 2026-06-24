From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaniko: 1.25.15 -> 1.25.20
Date: Wed, 24 Jun 2026 20:31:06 +0000
Message-ID: <535062.patch.18dbbedfea55@nixpkgs.nixlore.dev>
In-Reply-To: <535062@nixpkgs.nixlore.dev>
References: <535062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535062/commits/18dbbedfea5524b55a25232cdf088a8670b5da2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaniko/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kaniko/package.nix b/pkgs/by-name/ka/kaniko/package.nix
index bd6081171421..56bf94ff189a 100644
--- a/pkgs/by-name/ka/kaniko/package.nix
+++ b/pkgs/by-name/ka/kaniko/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kaniko";
-  version = "1.25.15";
+  version = "1.25.20";
 
   src = fetchFromGitHub {
     owner = "chainguard-forks";
     repo = "kaniko";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0d0QdNmR7FaybJJEq6bb9WshTg6dX3HtO9oESg1e4S4=";
+    hash = "sha256-Z2k5jx7FU1Zv3uSg7pMIn992eP4SOzg6TCJ3uvzaCxQ=";
   };
 
   vendorHash = null;

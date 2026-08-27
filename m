From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agru: 0.1.19 -> 0.4.0
Date: Thu, 27 Aug 2026 14:22:14 +0000
Message-ID: <557067.patch.7df0d7f0ba5b@nixpkgs.nixlore.dev>
In-Reply-To: <557067@nixpkgs.nixlore.dev>
References: <557067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557067/commits/7df0d7f0ba5b6fef96135eee09f17c6dde23d25c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agru/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ag/agru/package.nix b/pkgs/by-name/ag/agru/package.nix
index 0ad875f48644..f9dc6498b83c 100644
--- a/pkgs/by-name/ag/agru/package.nix
+++ b/pkgs/by-name/ag/agru/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "agru";
-  version = "0.1.19";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "etkecc";
     repo = "agru";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-K48f4wDGH7SYy69CYsTjM0WnwUxzWctV1NFR8IB/bYY=";
+    hash = "sha256-aE2DlJKq2xEvgXAjQTzYRQZbFw11uTWZqVeNL9xWG0Y=";
   };
 
   vendorHash = null;

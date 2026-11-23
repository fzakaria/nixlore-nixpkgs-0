From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaniko: 1.25.22 -> 1.25.25
Date: Mon, 23 Nov 2026 16:10:59 +0000
Message-ID: <592175.patch.2b4bc7188ce3@nixpkgs.nixlore.dev>
In-Reply-To: <592175@nixpkgs.nixlore.dev>
References: <592175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592175/commits/2b4bc7188ce38ea4d53a84067edae861a1a9f7ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaniko/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kaniko/package.nix b/pkgs/by-name/ka/kaniko/package.nix
index e2223bcc4409..480346eb3494 100644
--- a/pkgs/by-name/ka/kaniko/package.nix
+++ b/pkgs/by-name/ka/kaniko/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kaniko";
-  version = "1.25.22";
+  version = "1.25.25";
 
   src = fetchFromGitHub {
     owner = "chainguard-forks";
     repo = "kaniko";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-pwZMHTH5HL3bZacR7u3MEynwQQne+hM0L6qTFXyXnLM=";
+    hash = "sha256-wGS8DUcPSXzHYtWloGKbiqTGCxorlP1GRgEt87r5F5U=";
   };
 
   vendorHash = null;

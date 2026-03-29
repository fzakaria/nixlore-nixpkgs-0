From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irccat: 0.4.12 -> 0.4.13
Date: Sun, 29 Mar 2026 14:02:38 +0000
Message-ID: <504693.patch.bb5dc66a65d5@nixpkgs.nixlore.dev>
In-Reply-To: <504693@nixpkgs.nixlore.dev>
References: <504693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504693/commits/bb5dc66a65d59c02a1d2c428d28d7fa21d350970
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irccat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ir/irccat/package.nix b/pkgs/by-name/ir/irccat/package.nix
index b6d37c9ea3aa..7620581782e8 100644
--- a/pkgs/by-name/ir/irccat/package.nix
+++ b/pkgs/by-name/ir/irccat/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "irccat";
-  version = "0.4.12";
+  version = "0.4.13";
 
   src = fetchFromGitHub {
     owner = "irccloud";
     repo = "irccat";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-W6Qj+zg6jC304bEIQeFB8unSFgjV60zXV+I8hpw3AFA=";
+    hash = "sha256-mc5ccJnnDKTZr4GHI6YUOEr8Rwtkw1rrpL4gwOlLyb0=";
   };
 
   vendorHash = "sha256-SUE868jVJywqE0A5yjMWohrMw58OUnxGGxvcR8UzPfE=";

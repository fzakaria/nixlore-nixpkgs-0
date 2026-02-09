From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghw: 0.21.2 -> 0.22.0
Date: Mon, 09 Feb 2026 20:46:22 +0000
Message-ID: <488845.patch.c791b78a46de@nixpkgs.nixlore.dev>
In-Reply-To: <488845@nixpkgs.nixlore.dev>
References: <488845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488845/commits/c791b78a46de6db4c6726a54c9cef7da64b9c0a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghw/package.nix b/pkgs/by-name/gh/ghw/package.nix
index 4a48651f44e4..e3c0544bb948 100644
--- a/pkgs/by-name/gh/ghw/package.nix
+++ b/pkgs/by-name/gh/ghw/package.nix
@@ -6,15 +6,15 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ghw";
-  version = "0.21.2";
+  version = "0.22.0";
 
   src = fetchFromGitHub {
     owner = "jaypipes";
     repo = "ghw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WZGEhrgHmJ/4puvDPYLq3iU+Ddf1PnptRj0ehcDbjZQ=";
+    hash = "sha256-W3a6hKX8vsWe02uLUx9zIOmJiivIOa4Ja++iXVd8J3E=";
   };
-  vendorHash = "sha256-lItNgi65HQASNQufUdhvEoNtrltkW+0hBHUlFZjfneE=";
+  vendorHash = "sha256-REgtByhTlYQ3XyYleWAcrCymIWtWmltjx21tr2mtF7k=";
 
   subPackages = [ "cmd/..." ];
   doCheck = false; # wants to read from /sys and other places not allowed

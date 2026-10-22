From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dprint: enable __structuredAttrs
Date: Thu, 22 Oct 2026 14:49:25 +0000
Message-ID: <577407.patch.17ce1d9c5106@nixpkgs.nixlore.dev>
In-Reply-To: <577407@nixpkgs.nixlore.dev>
References: <577407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577407/commits/17ce1d9c5106c85bd324693965a6b47199d6cb46
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a64e1248d55ea8cb4c692adbb61f5c29a67983d)
---
 pkgs/by-name/dp/dprint/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index 9f47df84c524..ff549751cdec 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -15,6 +15,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dprint";
   version = "0.60.1";
+  __structuredAttrs = true;
 
   # Prefer repository rather than crate here
   #   - They have Cargo.lock in the repository

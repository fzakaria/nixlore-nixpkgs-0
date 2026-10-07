From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dprint: enable __structuredAttrs
Date: Wed, 07 Oct 2026 09:21:28 +0000
Message-ID: <571230.patch.6a64e1248d55@nixpkgs.nixlore.dev>
In-Reply-To: <571230@nixpkgs.nixlore.dev>
References: <571230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571230/commits/6a64e1248d55ea8cb4c692adbb61f5c29a67983d
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

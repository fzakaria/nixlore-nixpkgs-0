From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] near-facsimile: enable structuredAttrs
Date: Mon, 23 Nov 2026 21:25:37 +0000
Message-ID: <592270.patch.abe07f6f21b7@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/abe07f6f21b7d97078287f0970a4e79b16e9a83f
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/ne/near-facsimile/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/near-facsimile/package.nix b/pkgs/by-name/ne/near-facsimile/package.nix
index 800c926f27e2..2c69c0af063f 100644
--- a/pkgs/by-name/ne/near-facsimile/package.nix
+++ b/pkgs/by-name/ne/near-facsimile/package.nix
@@ -6,6 +6,8 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "near-facsimile";
   version = "1.0.9";
 

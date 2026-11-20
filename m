From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/38] near-facsimile: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:46:56 +0000
Message-ID: <590958.patch.abe07f6f21b7@nixpkgs.nixlore.dev>
In-Reply-To: <590958@nixpkgs.nixlore.dev>
References: <590958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590958/commits/abe07f6f21b7d97078287f0970a4e79b16e9a83f
X-GitHub-Login: iamanaws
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
 

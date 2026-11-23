From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] newdoc: enable structuredAttrs
Date: Mon, 23 Nov 2026 21:25:38 +0000
Message-ID: <592270.patch.0c891c7c8bf5@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/0c891c7c8bf5021fc5d936306266f35c72bc9ba7
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/ne/newdoc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/newdoc/package.nix b/pkgs/by-name/ne/newdoc/package.nix
index 15a297cc1200..a6b132a2eba8 100644
--- a/pkgs/by-name/ne/newdoc/package.nix
+++ b/pkgs/by-name/ne/newdoc/package.nix
@@ -6,6 +6,8 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "newdoc";
   version = "2.18.7";
 

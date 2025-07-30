From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rustc-unwrapped: add attribute
Date: Wed, 30 Jul 2025 12:23:41 +0000
Message-ID: <429588.patch.3570ad1e50ab@nixpkgs.nixlore.dev>
In-Reply-To: <429588@nixpkgs.nixlore.dev>
References: <429588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429588/commits/3570ad1e50ab7998b468073a4a542736e0dd8193
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustc.unwrapped is available, but it isn't spliced correctly.  Having
this attribute available at the top level is consistent with
e.g. rust-bindgen-unwrapped.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c1bfefcd72b..175673705270 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5961,6 +5961,7 @@ with pkgs;
     cargo-auditable-cargo-wrapper
     clippy
     rustc
+    rustc-unwrapped
     rustPlatform
     ;
 

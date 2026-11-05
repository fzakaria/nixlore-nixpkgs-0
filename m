From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-about: enable structuredAttrs
Date: Thu, 05 Nov 2026 01:48:31 +0000
Message-ID: <583423.patch.0e95de7e15e9@nixpkgs.nixlore.dev>
In-Reply-To: <583423@nixpkgs.nixlore.dev>
References: <583423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583423/commits/0e95de7e15e990e9d6b0b60868b2c9a8452716fc
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-about/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-about/package.nix b/pkgs/by-name/ca/cargo-about/package.nix
index b6cf4e260efe..b03048210176 100644
--- a/pkgs/by-name/ca/cargo-about/package.nix
+++ b/pkgs/by-name/ca/cargo-about/package.nix
@@ -10,6 +10,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-about";
   version = "0.9.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "EmbarkStudios";
     repo = "cargo-about";

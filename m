From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wit-bindgen: enable structuredAttrs
Date: Wed, 04 Nov 2026 21:17:27 +0000
Message-ID: <583322.patch.4d61dd7ef53a@nixpkgs.nixlore.dev>
In-Reply-To: <583322@nixpkgs.nixlore.dev>
References: <583322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583322/commits/4d61dd7ef53a5b4fa9f00fc6c57fa616df2c3657
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wit-bindgen/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wi/wit-bindgen/package.nix b/pkgs/by-name/wi/wit-bindgen/package.nix
index b8902f93b762..8f64968bf10d 100644
--- a/pkgs/by-name/wi/wit-bindgen/package.nix
+++ b/pkgs/by-name/wi/wit-bindgen/package.nix
@@ -8,6 +8,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wit-bindgen";
   version = "0.63.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "wit-bindgen";

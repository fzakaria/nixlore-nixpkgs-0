From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wkg: enable structuredAttrs
Date: Wed, 04 Nov 2026 21:19:15 +0000
Message-ID: <583323.patch.80659f18604e@nixpkgs.nixlore.dev>
In-Reply-To: <583323@nixpkgs.nixlore.dev>
References: <583323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583323/commits/80659f18604e417ab5ec2650137bafe55afe77af
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wk/wkg/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wk/wkg/package.nix b/pkgs/by-name/wk/wkg/package.nix
index d2256e7c0ec0..20473cceacc9 100644
--- a/pkgs/by-name/wk/wkg/package.nix
+++ b/pkgs/by-name/wk/wkg/package.nix
@@ -9,6 +9,9 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wkg";
   version = "0.15.1";
+
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "wasm-pkg-tools";

From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smeagol: enable __structuredAttrs
Date: Wed, 07 Oct 2026 10:29:27 +0000
Message-ID: <571265.patch.07021444e890@nixpkgs.nixlore.dev>
In-Reply-To: <571265@nixpkgs.nixlore.dev>
References: <571265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571265/commits/07021444e890e4ed68a25cb0ecb1e449b35574c1
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smeagol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sm/smeagol/package.nix b/pkgs/by-name/sm/smeagol/package.nix
index f3bae3886153..084eef11b8ea 100644
--- a/pkgs/by-name/sm/smeagol/package.nix
+++ b/pkgs/by-name/sm/smeagol/package.nix
@@ -13,6 +13,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "smeagol";
   version = "0.5.1";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "AustinWise";

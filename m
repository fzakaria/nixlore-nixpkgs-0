From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook: enable structuredAttrs
Date: Wed, 14 Oct 2026 03:12:23 +0000
Message-ID: <573863.patch.0bc00b49de1d@nixpkgs.nixlore.dev>
In-Reply-To: <573863@nixpkgs.nixlore.dev>
References: <573863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573863/commits/0bc00b49de1d24f33d87ff506cb67863e9233568
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/md/mdbook/package.nix b/pkgs/by-name/md/mdbook/package.nix
index 3f55eea140de..e421f8803341 100644
--- a/pkgs/by-name/md/mdbook/package.nix
+++ b/pkgs/by-name/md/mdbook/package.nix
@@ -14,6 +14,8 @@ rustPlatform.buildRustPackage rec {
   inherit version;
   pname = "mdbook";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "mdBook";

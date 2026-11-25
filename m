From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxipng: enable structuredAttrs
Date: Wed, 25 Nov 2026 15:18:39 +0000
Message-ID: <593128.patch.8599d25946af@nixpkgs.nixlore.dev>
In-Reply-To: <593128@nixpkgs.nixlore.dev>
References: <593128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593128/commits/8599d25946af93434fc09ab2ab687af77b1c871e
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxipng/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ox/oxipng/package.nix b/pkgs/by-name/ox/oxipng/package.nix
index 486f22bc4a8c..2c9e882d29e4 100644
--- a/pkgs/by-name/ox/oxipng/package.nix
+++ b/pkgs/by-name/ox/oxipng/package.nix
@@ -8,6 +8,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "10.2.1";
   pname = "oxipng";
 
+  __structuredAttrs = true;
+
   # do not use fetchCrate (only repository includes tests)
   src = fetchFromGitHub {
     owner = "oxipng";

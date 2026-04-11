From: "ManUtopiK" <emmanuel.salomon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maski: enable __structuredAttrs
Date: Sat, 11 Apr 2026 11:47:14 +0000
Message-ID: <508945.patch.9144b7bfe9ea@nixpkgs.nixlore.dev>
In-Reply-To: <508945@nixpkgs.nixlore.dev>
References: <508945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508945/commits/9144b7bfe9ea3c7b5bdb7f8ace66eb6072a74e36
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maski/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/maski/package.nix b/pkgs/by-name/ma/maski/package.nix
index e6f14c0d072b..165548b90895 100644
--- a/pkgs/by-name/ma/maski/package.nix
+++ b/pkgs/by-name/ma/maski/package.nix
@@ -8,6 +8,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "maski";
   version = "0.1.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ManUtopiK";
     repo = "maski";

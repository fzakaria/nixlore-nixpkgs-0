From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettier: Enable structured attributes and strict dependencies
Date: Sat, 24 Oct 2026 19:11:44 +0000
Message-ID: <578441.patch.1932e25d8ffd@nixpkgs.nixlore.dev>
In-Reply-To: <578441@nixpkgs.nixlore.dev>
References: <578441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578441/commits/1932e25d8ffda8770f22aef37b882ecd0c705374
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index e9953d60d16f..d9e9a49a32d1 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -137,6 +137,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "prettier";
   version = "3.9.10";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "prettier";
     repo = "prettier";

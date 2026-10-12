From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] git-igitt: Add __structuredAttrs
Date: Mon, 12 Oct 2026 08:38:34 +0000
Message-ID: <573109.patch.4e5d67365694@nixpkgs.nixlore.dev>
In-Reply-To: <573109@nixpkgs.nixlore.dev>
References: <573109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573109/commits/4e5d67365694096d1a251b0d265a1d03079f7c4a
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/gi/git-igitt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/git-igitt/package.nix b/pkgs/by-name/gi/git-igitt/package.nix
index 1296c5c6ac9b..f8ecd359c3e1 100644
--- a/pkgs/by-name/gi/git-igitt/package.nix
+++ b/pkgs/by-name/gi/git-igitt/package.nix
@@ -12,6 +12,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-igitt";
   version = "0.2.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "git-bahn";

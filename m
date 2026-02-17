From: "Evan Hatch" <44220750+evanlhatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/op/openspec/package.nix
Date: Tue, 17 Feb 2026 23:48:44 +0000
Message-ID: <491554.patch.6299ba559680@nixpkgs.nixlore.dev>
In-Reply-To: <491554@nixpkgs.nixlore.dev>
References: <491554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491554/commits/6299ba559680eea5a2432182fb29dc0f94403304
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/op/openspec/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openspec/package.nix b/pkgs/by-name/op/openspec/package.nix
index 695a977a7049..48ff97956b39 100644
--- a/pkgs/by-name/op/openspec/package.nix
+++ b/pkgs/by-name/op/openspec/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Fission-AI";
     repo = "OpenSpec";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-XdE8WGXdBm9FQKZJIJtnPCqpD20ontpINlfmqFmts3U=";
   };
 

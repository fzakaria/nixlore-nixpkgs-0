From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] deno: modernize
Date: Wed, 24 Jun 2026 09:25:40 +0000
Message-ID: <534873.patch.ec48013e0f8f@nixpkgs.nixlore.dev>
In-Reply-To: <534873@nixpkgs.nixlore.dev>
References: <534873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534873/commits/ec48013e0f8fde3995401ea2a803ec3ec833e6b5
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/de/deno/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index c2206231c324..496fe3f00ff2 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -35,6 +35,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deno";
   version = "2.8.3";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "denoland";
     repo = "deno";

From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: enable structuredAttrs for rusty-v8
Date: Mon, 16 Nov 2026 18:34:38 +0000
Message-ID: <589118.patch.c58b8f15b2bd@nixpkgs.nixlore.dev>
In-Reply-To: <589118@nixpkgs.nixlore.dev>
References: <589118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589118/commits/c58b8f15b2bd2352443a72b56c88fb49ca1de8dc
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/rusty-v8/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
index e566554f68fe..ec2c9b51e21e 100644
--- a/pkgs/by-name/de/deno/rusty-v8/default.nix
+++ b/pkgs/by-name/de/deno/rusty-v8/default.nix
@@ -73,6 +73,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rusty-v8";
   version = "150.4.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "denoland";
     repo = "rusty_v8";

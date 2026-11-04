From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esbuild: enable structuredAttrs
Date: Wed, 04 Nov 2026 08:29:53 +0000
Message-ID: <583095.patch.ed67c404722b@nixpkgs.nixlore.dev>
In-Reply-To: <583095@nixpkgs.nixlore.dev>
References: <583095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583095/commits/ed67c404722b4ec77980f04a78b642867ce3697f
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esbuild/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/es/esbuild/package.nix b/pkgs/by-name/es/esbuild/package.nix
index 75ce933d6998..be6532ee3f82 100644
--- a/pkgs/by-name/es/esbuild/package.nix
+++ b/pkgs/by-name/es/esbuild/package.nix
@@ -8,6 +8,8 @@ buildGoModule rec {
   pname = "esbuild";
   version = "0.27.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "evanw";
     repo = "esbuild";

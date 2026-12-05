From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfpm: enable structuredAttrs
Date: Sat, 05 Dec 2026 19:30:03 +0000
Message-ID: <598069.patch.fff0c2249726@nixpkgs.nixlore.dev>
In-Reply-To: <598069@nixpkgs.nixlore.dev>
References: <598069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598069/commits/fff0c2249726720d9cc4f57573e2593109daac48
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfpm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nf/nfpm/package.nix b/pkgs/by-name/nf/nfpm/package.nix
index 6a04e5e38551..79f01684014b 100644
--- a/pkgs/by-name/nf/nfpm/package.nix
+++ b/pkgs/by-name/nf/nfpm/package.nix
@@ -41,6 +41,8 @@ buildGoModule (finalAttrs: {
         --zsh  <(${emulator} $out/bin/nfpm completion zsh)
     '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Simple deb and rpm packager written in Go";
     homepage = "https://github.com/goreleaser/nfpm";

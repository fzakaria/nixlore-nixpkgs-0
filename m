From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/48] glooctl: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:22 +0000
Message-ID: <571819.patch.0a008b3fcc4b@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/0a008b3fcc4b3a4a36408bd805255f062316247b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glooctl/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gl/glooctl/package.nix b/pkgs/by-name/gl/glooctl/package.nix
index 609a0465e4ae..bef29f4d8d5e 100644
--- a/pkgs/by-name/gl/glooctl/package.nix
+++ b/pkgs/by-name/gl/glooctl/package.nix
@@ -23,8 +23,6 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  strictDeps = true;
-
   ldflags = [
     "-s"
     "-X github.com/solo-io/gloo/pkg/version.Version=${finalAttrs.version}"

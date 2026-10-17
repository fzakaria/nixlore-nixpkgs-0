From: "Jory Severijnse" <jory@severijnse.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] cfait: move __structuredAttrs after version
Date: Sat, 17 Oct 2026 11:59:03 +0000
Message-ID: <575223.patch.a067232781dd@nixpkgs.nixlore.dev>
In-Reply-To: <575223@nixpkgs.nixlore.dev>
References: <575223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575223/commits/a067232781dd8f546aa0e38c3fb1a77db6ceaacb
X-GitHub-Login: JorySeverijnse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfait/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
index a2ae8a4f51e6..2495fe4341fd 100644
--- a/pkgs/by-name/cf/cfait/package.nix
+++ b/pkgs/by-name/cf/cfait/package.nix
@@ -7,10 +7,9 @@
   cacert,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
-  __structuredAttrs = true;
-
   pname = "cfait";
   version = "1.2.1";
+  __structuredAttrs = true;
 
   src = fetchFromGitea {
     domain = "git.disroot.org";

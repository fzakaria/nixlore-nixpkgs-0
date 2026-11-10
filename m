From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] woodpecker-plugin-git: 2.12.0 -> 2.12.1
Date: Tue, 10 Nov 2026 17:28:10 +0000
Message-ID: <586270.patch.1a195233bb3c@nixpkgs.nixlore.dev>
In-Reply-To: <586270@nixpkgs.nixlore.dev>
References: <586270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586270/commits/1a195233bb3c0a57e8413e8e76a107f00e3c7cb2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/woodpecker-ci/plugin-git/compare/2.12.0...2.12.1

Changelog: https://github.com/woodpecker-ci/plugin-git/releases/tag/2.12.1
---
 pkgs/by-name/wo/woodpecker-plugin-git/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/woodpecker-plugin-git/package.nix b/pkgs/by-name/wo/woodpecker-plugin-git/package.nix
index 613b1caa15c2..e81d3f562883 100644
--- a/pkgs/by-name/wo/woodpecker-plugin-git/package.nix
+++ b/pkgs/by-name/wo/woodpecker-plugin-git/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "woodpecker-plugin-git";
-  version = "2.12.0";
+  version = "2.12.1";
 
   src = fetchFromGitHub {
     owner = "woodpecker-ci";
     repo = "plugin-git";
     tag = finalAttrs.version;
-    hash = "sha256-mLGGMt8XGbc235oLl/gcRLLIEioQEfzUgq6ofx4L7Tw=";
+    hash = "sha256-j5cnOnL+nG06d0qnGTRH9O5dxV0Fi+4jhmumxgQF1J0=";
   };
 
   vendorHash = "sha256-d9FbboPtqh856zcsDOvm3uzLUsU7PuvaUiO1/U1kooM=";

From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: use node 24
Date: Sun, 01 Nov 2026 16:47:25 +0000
Message-ID: <581826.patch.9fc6e2d01007@nixpkgs.nixlore.dev>
In-Reply-To: <581826@nixpkgs.nixlore.dev>
References: <581826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581826/commits/9fc6e2d010071cfd4670f9f7dc84ec7136041b18
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node 22 will be removed soon as it will go end-of-life during release 26.11.

Upstream uses v24 in the current release.
---
 pkgs/by-name/ma/mastodon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mastodon/package.nix b/pkgs/by-name/ma/mastodon/package.nix
index 8d363f797613..ba815c9991bd 100644
--- a/pkgs/by-name/ma/mastodon/package.nix
+++ b/pkgs/by-name/ma/mastodon/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  nodejs-slim_22,
+  nodejs-slim_24,
   bundlerEnv,
   nixosTests,
   yarn-berry_4,
@@ -22,7 +22,7 @@
   yarnMissingHashes ? srcOverride.yarnMissingHashes,
 }:
 let
-  nodejs-slim = nodejs-slim_22;
+  nodejs-slim = nodejs-slim_24;
   ruby = ruby_3_4;
   yarn-berry = yarn-berry_4.override { nodejs = nodejs-slim; };
 in

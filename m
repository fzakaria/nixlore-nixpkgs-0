From: "Edgar Pireyn" <edgar@pireyn.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slskd: nodejs_20 EOL -> nodejs_24
Date: Sat, 02 May 2026 02:28:08 +0000
Message-ID: <515712.patch.7de03a8711d9@nixpkgs.nixlore.dev>
In-Reply-To: <515712@nixpkgs.nixlore.dev>
References: <515712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515712/commits/7de03a8711d902386ad1b0b4753ce97e0a9e700f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c4cf2d95abf565412d89ac9b1ca02420176b0fde)
---
 pkgs/by-name/sl/slskd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slskd/package.nix b/pkgs/by-name/sl/slskd/package.nix
index f5a555bc175b..eb1d76b0f8d9 100644
--- a/pkgs/by-name/sl/slskd/package.nix
+++ b/pkgs/by-name/sl/slskd/package.nix
@@ -6,14 +6,14 @@
   fetchFromGitHub,
   fetchNpmDeps,
   mono,
-  nodejs_20,
+  nodejs_24,
   slskd,
   testers,
   nix-update-script,
 }:
 
 let
-  nodejs = nodejs_20;
+  nodejs = nodejs_24;
   # https://github.com/NixOS/nixpkgs/blob/d88947e91716390bdbefccdf16f7bebcc41436eb/pkgs/build-support/node/build-npm-package/default.nix#L62
   npmHooks = buildPackages.npmHooks.override { inherit nodejs; };
 in

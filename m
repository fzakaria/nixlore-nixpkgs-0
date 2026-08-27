From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] jjui: buildGo125Module -> buildGoModule
Date: Thu, 27 Aug 2026 19:19:15 +0000
Message-ID: <557134.patch.8ec81ae9fa8c@nixpkgs.nixlore.dev>
In-Reply-To: <557134@nixpkgs.nixlore.dev>
References: <557134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557134/commits/8ec81ae9fa8ca08177f0c23f0cdb3e67cd4664b5
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jjui appears to build fine with this unpinned. originally pinned in
7512c7d23d6f691d8399424cccd85e4cee38431f, though we're having trouble
discerning why exactly that happened.
---
 pkgs/by-name/jj/jjui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
index c9f17b2eaf62..0213bd89512c 100644
--- a/pkgs/by-name/jj/jjui/package.nix
+++ b/pkgs/by-name/jj/jjui/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  buildGo125Module,
+  buildGoModule,
   fetchFromGitHub,
   nix-update-script,
   versionCheckHook,
   stdenv,
 }:
-buildGo125Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "jjui";
   version = "0.10.9";
   __structuredAttrs = true;

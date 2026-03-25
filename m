From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] etcd_3_4: use buildGoModule
Date: Wed, 25 Mar 2026 09:52:54 +0000
Message-ID: <503305.patch.485b27214f42@nixpkgs.nixlore.dev>
In-Reply-To: <503305@nixpkgs.nixlore.dev>
References: <503305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503305/commits/485b27214f42f3826a7f58ae0546ba3ea778cfeb
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previously used Go version is end-of-life.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
(cherry picked from commit 9c57d8c52f893d36127ff8339d34dc13f0f8e5b9)
---
 pkgs/by-name/et/etcd_3_4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/etcd_3_4/package.nix b/pkgs/by-name/et/etcd_3_4/package.nix
index 046f5ba224c5..4e9b78e3a483 100644
--- a/pkgs/by-name/et/etcd_3_4/package.nix
+++ b/pkgs/by-name/et/etcd_3_4/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  buildGo124Module,
+  buildGoModule,
   fetchFromGitHub,
   nixosTests,
 }:
 
-buildGo124Module rec {
+buildGoModule rec {
   pname = "etcd";
   version = "3.4.42";
 

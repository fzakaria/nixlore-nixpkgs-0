From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/28] gitlab-container-registry: use buildGo125Module
Date: Fri, 13 Feb 2026 15:48:04 +0000
Message-ID: <490142.patch.72738526b5e0@nixpkgs.nixlore.dev>
In-Reply-To: <490142@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142/commits/72738526b5e0e1928c4466558c932e6efc2c4efe
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previously used Go version is end-of-life.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/gi/gitlab-container-registry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
index e6b81ca551b5..47d4f8e6142f 100644
--- a/pkgs/by-name/gi/gitlab-container-registry/package.nix
+++ b/pkgs/by-name/gi/gitlab-container-registry/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  buildGo124Module,
+  buildGo125Module,
   fetchFromGitLab,
 }:
 
-buildGo124Module rec {
+buildGo125Module rec {
   pname = "gitlab-container-registry";
   version = "4.36.0";
   rev = "v${version}-gitlab";

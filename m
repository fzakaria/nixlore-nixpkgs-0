From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gl-gsync-demo: fix invalid unstable version scheme
Date: Fri, 21 Aug 2026 22:09:27 +0000
Message-ID: <555217.patch.9df9ad01b729@nixpkgs.nixlore.dev>
In-Reply-To: <555217@nixpkgs.nixlore.dev>
References: <555217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555217/commits/9df9ad01b729e51982e1925f632bd35572ec3117
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/issues/541820

There is a 1.0 tag made in 2016-12-10, from https://github.com/dahenry/gl-gsync-demo/tags
---
 pkgs/by-name/gl/gl-gsync-demo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/gl-gsync-demo/package.nix b/pkgs/by-name/gl/gl-gsync-demo/package.nix
index b1cd39c7faa8..c556bccb0e9d 100644
--- a/pkgs/by-name/gl/gl-gsync-demo/package.nix
+++ b/pkgs/by-name/gl/gl-gsync-demo/package.nix
@@ -15,7 +15,7 @@ in
 
 stdenv.mkDerivation {
   pname = "gl-gsync-demo";
-  version = "unstable-2020-12-27";
+  version = "1.0-unstable-2020-12-27";
 
   src = fetchFromGitHub {
     owner = "dahenry";

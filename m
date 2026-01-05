From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armagetronad: 0.2.9.2.3 -> 0.2.9.2.5
Date: Mon, 05 Jan 2026 08:25:17 +0000
Message-ID: <477075.patch.3c7d81d49ac3@nixpkgs.nixlore.dev>
In-Reply-To: <477075@nixpkgs.nixlore.dev>
References: <477075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477075/commits/3c7d81d49ac38b1daf4a47ccecf9679f9b2dd2f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 49acaae78667cbd41d4635f739a8d5caf8280c58)
---
 pkgs/by-name/ar/armagetronad/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/armagetronad/package.nix b/pkgs/by-name/ar/armagetronad/package.nix
index 146fe963c05e..78d217979804 100644
--- a/pkgs/by-name/ar/armagetronad/package.nix
+++ b/pkgs/by-name/ar/armagetronad/package.nix
@@ -50,9 +50,9 @@ let
       # https://gitlab.com/armagetronad/armagetronad/-/tags
       ${latestVersionMajor} =
         let
-          version = "${latestVersionMajor}.2.3";
+          version = "${latestVersionMajor}.2.5";
           rev = "v${version}";
-          hash = "sha256-lfYJ3luGK9hB0aiiBiJIqq5ddANqGaVtKXckbo4fl2g=";
+          hash = "sha256-bj+oUqz0WHAjZ0iS7GlbIfLeMFSPQkH99mPaLdapkPo=";
         in
         dedicatedServer: {
           inherit version;
@@ -98,8 +98,8 @@ let
       # https://gitlab.com/armagetronad/armagetronad/-/commits/hack-0.2.8-sty+ct+ap/?ref_type=heads
       "${latestVersionMajor}-sty+ct+ap" =
         let
-          rev = "c907ee3efd76f3b1e6eb41257cf7127f3eab280c";
-          hash = "sha256-d5uWBSz07OinbGHoxUQ64go3eOugLu/tWNjeihobQdo=";
+          rev = "22fdbee08ca301c09ae4dee7210ccef02536670d";
+          hash = "sha256-F+nnQxI2TTTa+gJYWjQPFjd8tQLCh/dEu/oTV0ie8BI=";
         in
         dedicatedServer: {
           version = "${latestVersionMajor}-sty+ct+ap-${lib.substring 0 8 rev}";

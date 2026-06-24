From: "Manuel Hutter" <manuel@hutter.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] citrix-workspace: 26.04.0.73 -> 26.04.0.105
Date: Wed, 24 Jun 2026 08:54:32 +0000
Message-ID: <534861.patch.a7a471679816@nixpkgs.nixlore.dev>
In-Reply-To: <534861@nixpkgs.nixlore.dev>
References: <534861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534861/commits/a7a4716798167eb24b94d9a9a5a7f14f961db2bc
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Manuel Hutter <manuel@hutter.io>
---
 pkgs/by-name/ci/citrix-workspace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
index 7b1f996bfcf2..79155f5fe206 100644
--- a/pkgs/by-name/ci/citrix-workspace/package.nix
+++ b/pkgs/by-name/ci/citrix-workspace/package.nix
@@ -118,11 +118,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "citrix-workspace";
-  version = "26.04.0.73";
+  version = "26.04.0.105";
 
   src = requireFile rec {
     name = "linuxx64-${version}.tar.gz";
-    sha256 = "1hp6ax0ix3id94njd43a35af3ydlb6sqwvbbabd5xp8d511m695f";
+    sha256 = "1kl6b1ldjd9gb6cmvhxf6ggvc3amq1kz0qwjlb1fp6dxx0pivwm8";
 
     message = ''
       In order to use Citrix Workspace, you need to comply with the Citrix EULA and download

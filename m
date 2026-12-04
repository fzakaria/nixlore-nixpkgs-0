From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] openexr: 3.5.2 -> 3.5.4
Date: Fri, 04 Dec 2026 11:45:14 +0000
Message-ID: <597473.patch.c347c3392c11@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/c347c3392c118a8ec937218f3755e4aff4bff7d3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114514.c6Oxdpny3ozumNC_-2XF_QizSShYMI3u8Aahu38215U@z>

(cherry picked from commit 50ad8446914db123706f65f6deb18a0be0b0a95e)
---
 pkgs/by-name/op/openexr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openexr/package.nix b/pkgs/by-name/op/openexr/package.nix
index a78f6e95c33b..3416c6132f36 100644
--- a/pkgs/by-name/op/openexr/package.nix
+++ b/pkgs/by-name/op/openexr/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openexr";
-  version = "3.5.2";
+  version = "3.5.4";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openexr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6COvxY+LU4YxubpqjNTnYXMfDmMWXslQUYvd68+GgMQ=";
+    hash = "sha256-IUo2VLBlAiOvUyz+KJ/PBOIhJ7nOv9EwmuGgDF+G8os=";
   };
 
   outputs = [

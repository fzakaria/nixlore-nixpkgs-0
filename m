From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-ui-canonical: 0.22.0 -> 0.22.1
Date: Tue, 27 Oct 2026 12:02:32 +0000
Message-ID: <579634.patch.7929c8bffe36@nixpkgs.nixlore.dev>
In-Reply-To: <579634@nixpkgs.nixlore.dev>
References: <579634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579634/commits/7929c8bffe361a9e0b8278c48bc274aecda5b884
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zabbly/incus-ui-canonical/compare/incus-0.22.0...incus-0.22.1
---
 pkgs/by-name/in/incus-ui-canonical/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/incus-ui-canonical/package.nix b/pkgs/by-name/in/incus-ui-canonical/package.nix
index 88adc1058514..ac825582ab52 100644
--- a/pkgs/by-name/in/incus-ui-canonical/package.nix
+++ b/pkgs/by-name/in/incus-ui-canonical/package.nix
@@ -20,14 +20,14 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "incus-ui-canonical";
-  version = "0.22.0";
+  version = "0.22.1";
 
   src = fetchFromGitHub {
     owner = "zabbly";
     repo = "incus-ui-canonical";
     # only use tags prefixed by incus- they are the tested fork versions
     tag = "incus-${finalAttrs.version}";
-    hash = "sha256-/y6WGjgm2qp8RlkI41MlOEe029ejF73xaAwEAeGBG2I=";
+    hash = "sha256-x9EW/MNABRXPJrkRlkR8o3thY93e4l6Zl1pcmIRLp0c=";
   };
 
   offlineCache = fetchYarnDeps {

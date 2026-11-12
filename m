From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-ui-canonical: 0.22.1 -> 0.23.1.0
Date: Thu, 12 Nov 2026 16:02:34 +0000
Message-ID: <587252.patch.cfbdc9051d17@nixpkgs.nixlore.dev>
In-Reply-To: <587252@nixpkgs.nixlore.dev>
References: <587252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587252/commits/cfbdc9051d1789ffa9cf85c425fdf930a74f66ad
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incus-ui-canonical/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/incus-ui-canonical/package.nix b/pkgs/by-name/in/incus-ui-canonical/package.nix
index ac825582ab52..2e53c52dc832 100644
--- a/pkgs/by-name/in/incus-ui-canonical/package.nix
+++ b/pkgs/by-name/in/incus-ui-canonical/package.nix
@@ -20,19 +20,19 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "incus-ui-canonical";
-  version = "0.22.1";
+  version = "0.23.1.0";
 
   src = fetchFromGitHub {
     owner = "zabbly";
     repo = "incus-ui-canonical";
     # only use tags prefixed by incus- they are the tested fork versions
     tag = "incus-${finalAttrs.version}";
-    hash = "sha256-x9EW/MNABRXPJrkRlkR8o3thY93e4l6Zl1pcmIRLp0c=";
+    hash = "sha256-/2Xr3LehD6btk73LRzjeLE5UWvh6fUhC7WRJWkqcu7E=";
   };
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-eypKHn+BHwidSfaTzAUINmznrNSb6WNbT24qTMvOQ5M=";
+    hash = "sha256-57QwpgyiIT/Qx8rhEPbkE7CVnruJEi6tidcWGK6+s8w=";
   };
 
   nativeBuildInputs = [

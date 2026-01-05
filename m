From: "Jakob Ankarhem" <jakob@ankarhem.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] happy-coder: 0.11.2 -> 0.13.0
Date: Mon, 05 Jan 2026 09:52:30 +0000
Message-ID: <477093.patch.1b88da321559@nixpkgs.nixlore.dev>
In-Reply-To: <477093@nixpkgs.nixlore.dev>
References: <477093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477093/commits/1b88da3215598e2445d896709648ae19a9f77661
X-GitHub-Login: ankarhem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/happy-coder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/happy-coder/package.nix b/pkgs/by-name/ha/happy-coder/package.nix
index 1c412a51a033..8eb90f951ac3 100644
--- a/pkgs/by-name/ha/happy-coder/package.nix
+++ b/pkgs/by-name/ha/happy-coder/package.nix
@@ -12,18 +12,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "happy-coder";
-  version = "0.11.2";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "slopus";
     repo = "happy-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WKzbpxHqE3Dxqy/PDj51tM9+Wl2Pallfrc5UU2MxNn8=";
+    hash = "sha256-q4o8FHBhZsNL+D8rREjPzI1ky5+p3YNSxKc1OlA2pcs=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-3/qcbCJ+Iwc+9zPCHKsCv05QZHPUp0it+QR3z7m+ssw=";
+    hash = "sha256-DlUUAj5b47KFhUBsftLjxYJJxyCxW9/xfp3WUCCClDY=";
   };
 
   nativeBuildInputs = [

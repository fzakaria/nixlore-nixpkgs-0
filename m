From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockpit-podman: 132 -> 133
Date: Tue, 10 Nov 2026 23:48:47 +0000
Message-ID: <586477.patch.0b81da1224fa@nixpkgs.nixlore.dev>
In-Reply-To: <586477@nixpkgs.nixlore.dev>
References: <586477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586477/commits/0b81da1224fa552b84cdebb28c9b6c11ac3a4b2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit-podman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cockpit-podman/package.nix b/pkgs/by-name/co/cockpit-podman/package.nix
index c71d44a16d28..4782dc3e8cc7 100644
--- a/pkgs/by-name/co/cockpit-podman/package.nix
+++ b/pkgs/by-name/co/cockpit-podman/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cockpit-podman";
-  version = "132";
+  version = "133";
 
   src = fetchFromGitHub {
     owner = "cockpit-project";
     repo = "cockpit-podman";
     tag = finalAttrs.version;
-    hash = "sha256-qVndv+FVQxP5NirLPjsz9k9em/r+yakaeUTVpdOJOAI=";
+    hash = "sha256-RCMSfaCyKewIFQ7YB+VJVg6SfIFC3cw3Q7tmhNkDCCg=";
 
     fetchSubmodules = true;
     postFetch = "cp $out/node_modules/.package-lock.json $out/package-lock.json";

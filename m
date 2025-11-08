From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containerd: 2.1.4 -> 2.1.5
Date: Sat, 08 Nov 2025 15:38:27 +0000
Message-ID: <459787.patch.965963559e3f@nixpkgs.nixlore.dev>
In-Reply-To: <459787@nixpkgs.nixlore.dev>
References: <459787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459787/commits/965963559e3f46771775aea0d01c5dd0b32c4406
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-25621 and CVE-2025-64329.

https://github.com/containerd/containerd/releases/tag/v2.1.5

Not-cherry-picked-because: unstable will be bumped to the 2.2.x branch
---
 pkgs/by-name/co/containerd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
index f6d10b64b689..2e3ab46c7b9d 100644
--- a/pkgs/by-name/co/containerd/package.nix
+++ b/pkgs/by-name/co/containerd/package.nix
@@ -16,7 +16,7 @@
 
 buildGoModule rec {
   pname = "containerd";
-  version = "2.1.4";
+  version = "2.1.5";
 
   outputs = [
     "out"
@@ -28,7 +28,7 @@ buildGoModule rec {
     owner = "containerd";
     repo = "containerd";
     tag = "v${version}";
-    hash = "sha256-eC9mfB/FWDxOGucNizHBiRkhkEFDdSxu9vRnXZp5Tug=";
+    hash = "sha256-P948Rn11kAENAX3qHrSmIdV6VgybbuHdOTAgcYWk2bg=";
   };
 
   postPatch = "patchShebangs .";

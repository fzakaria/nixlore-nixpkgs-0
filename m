From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prs: 0.5.4 -> 0.5.6
Date: Tue, 04 Nov 2025 07:13:06 +0000
Message-ID: <458362.patch.c2118a68ec03@nixpkgs.nixlore.dev>
In-Reply-To: <458362@nixpkgs.nixlore.dev>
References: <458362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458362/commits/c2118a68ec034735b088bb09266c1c2f203e2e85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prs/package.nix b/pkgs/by-name/pr/prs/package.nix
index 3ad7be627cd4..28824bd381e2 100644
--- a/pkgs/by-name/pr/prs/package.nix
+++ b/pkgs/by-name/pr/prs/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prs";
-  version = "0.5.4";
+  version = "0.5.6";
 
   src = fetchFromGitLab {
     owner = "timvisee";
     repo = "prs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RWquV2apUazgGiwzTc0cMzKNItJOBZDSRMp13k+mhS0=";
+    hash = "sha256-oV5i93+4+ZI1ngZX6A68vXQ3NtjChK8AzgjZC3URmBw=";
   };
 
-  cargoHash = "sha256-v5jZJQHXxMENJ5EbZjoI4sZ0EpCfVZOkOX442S1TReU=";
+  cargoHash = "sha256-430/6Ww+PUBwyDs5vWLsMyHDEfF9wxgYZd455G5sj/w=";
 
   nativeBuildInputs = [
     gpgme

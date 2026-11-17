From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tock: 2.0.8 -> 2.1.0
Date: Tue, 17 Nov 2026 07:10:34 +0000
Message-ID: <589365.patch.e520ecdf5f24@nixpkgs.nixlore.dev>
In-Reply-To: <589365@nixpkgs.nixlore.dev>
References: <589365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589365/commits/e520ecdf5f2418b43a4f563967830027bd7a5598
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tock/package.nix b/pkgs/by-name/to/tock/package.nix
index 24bc48570828..fe3132988e00 100644
--- a/pkgs/by-name/to/tock/package.nix
+++ b/pkgs/by-name/to/tock/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "tock";
-  version = "2.0.8";
+  version = "2.1.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kriuchkov";
     repo = "tock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4RvQ0MMJAttWcVPUc07uvYolbkcudB4fNdsCR4k8iEU=";
+    hash = "sha256-RGgBsuB169NbFj+neqyX/OJU872V4X65+wE+B73lfj4=";
   };
 
-  vendorHash = "sha256-b6zrhDf4iRnnMWIlxCyQjr0LakZbavc11xCu6X0bJOs=";
+  vendorHash = "sha256-D7753Yu4NGE4AdTyDtLCM+nCZJHj9Eb5aP1STehARQo=";
 
   ldflags = [
     "-s"

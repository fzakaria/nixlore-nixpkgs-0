From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocm: 1.0.15 -> 1.0.16
Date: Thu, 10 Sep 2026 18:48:24 +0000
Message-ID: <561972.patch.9d3b0cf51a99@nixpkgs.nixlore.dev>
In-Reply-To: <561972@nixpkgs.nixlore.dev>
References: <561972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561972/commits/9d3b0cf51a995332033fe8c9a29d4d64a6fa5dcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocm/package.nix b/pkgs/by-name/oc/ocm/package.nix
index 93083f9d2b19..2e2cb624b49b 100644
--- a/pkgs/by-name/oc/ocm/package.nix
+++ b/pkgs/by-name/oc/ocm/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ocm";
-  version = "1.0.15";
+  version = "1.0.16";
 
   src = fetchFromGitHub {
     owner = "openshift-online";
     repo = "ocm-cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-/WSWifl5UH34d2/I/874ZTHzJwI0QyoXq5QGuz4dzZE=";
+    sha256 = "sha256-jIUpr1lzRWqilB5LISJb/hbtdZeyHAAZmTooHAxAPuo=";
   };
 
-  vendorHash = "sha256-1+H2DoSsPqg6JXWLVFyQ4eBTU3EqySTA2fe9BBWbjMg=";
+  vendorHash = "sha256-cIp5loQRzblChtJAhQNhsx4usHdgLW//N7FxYGEPJvw=";
 
   # Strip the final binary.
   ldflags = [

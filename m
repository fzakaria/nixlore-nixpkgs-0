From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] autobrr: 1.90.0 -> 1.91.1
Date: Fri, 20 Nov 2026 18:28:14 +0000
Message-ID: <590949.patch.42254317ed61@nixpkgs.nixlore.dev>
In-Reply-To: <590949@nixpkgs.nixlore.dev>
References: <590949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590949/commits/42254317ed616fac3910a34b57d128c236faa13d
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autobrr/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
index 24c9949a4357..4f373e136d10 100644
--- a/pkgs/by-name/au/autobrr/package.nix
+++ b/pkgs/by-name/au/autobrr/package.nix
@@ -18,18 +18,19 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "autobrr";
-  version = "1.90.0";
+  version = "1.91.1";
 
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "autobrr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Her0vuexuxzeW/cVLLQUMSTQVbMnOP0tkJRfqg0ZkL0=";
+    hash = "sha256-L5fo77TFnanhIgTQQDQH27W88lIoanj1b6lL/7k+U5o=";
   };
 
-  vendorHash = "sha256-97U3ZOJK/3klKxV8L68Ul6DvFQN1Ow/igtUE94DAfD0=";
+  vendorHash = "sha256-tHcO0+ZlXxZfqygsoDqORuYRyGsvvqQFNfRfmH23Gx4=";
 
   excludedPackages = [
+    "cmd/autobrr-desktop"
     "test/mockdiscord"
     "test/mockindexer"
   ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] testkube: 2.2.6 -> 2.3.0
Date: Sat, 04 Oct 2025 22:16:59 +0000
Message-ID: <448656.patch.6b2734fc2724@nixpkgs.nixlore.dev>
In-Reply-To: <448656@nixpkgs.nixlore.dev>
References: <448656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448656/commits/6b2734fc2724f744932ff77dbeee73d1a378810d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/testkube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/testkube/package.nix b/pkgs/by-name/te/testkube/package.nix
index 388ad67fe6a7..2b1d9502de74 100644
--- a/pkgs/by-name/te/testkube/package.nix
+++ b/pkgs/by-name/te/testkube/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule rec {
   pname = "testkube";
-  version = "2.2.6";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "kubeshop";
     repo = "testkube";
     rev = "v${version}";
-    hash = "sha256-aAE3Mb39ddy9I4Ftzb5WKRlcIv7iTrZ8mRsjjyyZv9Y=";
+    hash = "sha256-hliKWnJ6JAj5186QVMCFvOxjADgjL5pq4fwiCjtctaw=";
   };
 
-  vendorHash = "sha256-WaanaknTuCnjBjxIi39ZHTqh3C92rLQAPRFx0o7dwZY=";
+  vendorHash = "sha256-0Vji2rfXhjQYye9hmuNPX9kAV8vOvDJIepFUjpbFvQc=";
 
   ldflags = [
     "-X main.version=${version}"

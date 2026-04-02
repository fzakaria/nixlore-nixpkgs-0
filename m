From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nova: 3.11.13 -> 3.11.14
Date: Thu, 02 Apr 2026 01:13:26 +0000
Message-ID: <505873.patch.57d7bc13fd31@nixpkgs.nixlore.dev>
In-Reply-To: <505873@nixpkgs.nixlore.dev>
References: <505873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505873/commits/57d7bc13fd318cbc1eb79c187652c2b15ea6a578
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nova/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nova/package.nix b/pkgs/by-name/no/nova/package.nix
index 3427311e4a1f..68a0051ce97e 100644
--- a/pkgs/by-name/no/nova/package.nix
+++ b/pkgs/by-name/no/nova/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nova";
-  version = "3.11.13";
+  version = "3.11.14";
 
   src = fetchFromGitHub {
     owner = "FairwindsOps";
     repo = "nova";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-t3Qvt+Bfn5TSGQgYsdyT/ih2COIld/ZV+hTMG9m8q0U=";
+    hash = "sha256-leMDcw17rD08zIcJ9mkcD0VJE0o8pS6F31nFjDLT67Q=";
   };
 
-  vendorHash = "sha256-k6gIt3bSvzVg/JdANQ6M9lMMlZ1hftmLrkRWrvkoync=";
+  vendorHash = "sha256-OICuGfnMkx25GL5aoaozselXgJxOZt3vANCSan2ZGs8=";
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"

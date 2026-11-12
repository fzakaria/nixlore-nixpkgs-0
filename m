From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kyverno: 1.19.2 -> 1.20.0
Date: Thu, 12 Nov 2026 13:11:51 +0000
Message-ID: <587192.patch.2e955ca49029@nixpkgs.nixlore.dev>
In-Reply-To: <587192@nixpkgs.nixlore.dev>
References: <587192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587192/commits/2e955ca490291f93a8dfd4ce083001f7e05f608d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ky/kyverno/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ky/kyverno/package.nix b/pkgs/by-name/ky/kyverno/package.nix
index 0c7ed2da2ca0..40f6404b39d9 100644
--- a/pkgs/by-name/ky/kyverno/package.nix
+++ b/pkgs/by-name/ky/kyverno/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kyverno";
-  version = "1.19.2";
+  version = "1.20.0";
 
   src = fetchFromGitHub {
     owner = "kyverno";
     repo = "kyverno";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Q94qvOTrGl/82cooREqFAw+G7lY/tnpmaOb1JA2ZYOQ=";
+    hash = "sha256-oVDbcImJqcWcpRdvLKqSN/17wMS4fjrpAKaMKd7ubLg=";
   };
 
   ldflags = [
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
     "-X github.com/kyverno/kyverno/pkg/version.BuildTime=1970-01-01_00:00:00"
   ];
 
-  vendorHash = "sha256-boLJoLF6eNYy1anNiQ+aGy5/hY23t4WULdEjFLTUrCk=";
+  vendorHash = "sha256-sDGPHvhP2jZKMRtH15PjmmybrIqAATk3T1QMUY1v8ck=";
 
   subPackages = [ "cmd/cli/kubectl-kyverno" ];
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smcroute: 2.5.7 -> 2.6.0
Date: Sat, 27 Jun 2026 08:41:13 +0000
Message-ID: <535947.patch.e2771182773b@nixpkgs.nixlore.dev>
In-Reply-To: <535947@nixpkgs.nixlore.dev>
References: <535947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535947/commits/e2771182773b266c94d451f64b5f78e93e22571a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smcroute/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smcroute/package.nix b/pkgs/by-name/sm/smcroute/package.nix
index 01b8b4243fc9..6374182dc489 100644
--- a/pkgs/by-name/sm/smcroute/package.nix
+++ b/pkgs/by-name/sm/smcroute/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "smcroute";
-  version = "2.5.7";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "troglobit";
     repo = "smcroute";
     rev = finalAttrs.version;
-    sha256 = "sha256-b1FsaDw5wAZkOwc6Y7TsMwyfxIRQ2rNUTK+knEzOn7w=";
+    sha256 = "sha256-UaIiYtPD6nsk5ZnqoWJ6SOsvmM3xIcu/ImqG5ESPOo0=";
   };
 
   nativeBuildInputs = [

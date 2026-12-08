From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goeland: 0.29.2 -> 0.30.1
Date: Tue, 08 Dec 2026 00:31:14 +0000
Message-ID: <599028.patch.2d7560844d52@nixpkgs.nixlore.dev>
In-Reply-To: <599028@nixpkgs.nixlore.dev>
References: <599028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599028/commits/2d7560844d52b906ba6fcef8939bdaf5a4d7bfa1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goeland/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goeland/package.nix b/pkgs/by-name/go/goeland/package.nix
index 0eb4c89e3118..3c275b7a793b 100644
--- a/pkgs/by-name/go/goeland/package.nix
+++ b/pkgs/by-name/go/goeland/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "goeland";
-  version = "0.29.2";
+  version = "0.30.1";
 
   src = fetchFromGitHub {
     owner = "slurdge";
     repo = "goeland";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-U9n7qCUlft27GzGGBDmKmajWVl3v+v9WQmOB1/84KtQ=";
+    sha256 = "sha256-AdG9oWWIG2rci9GIqOemvfKCnK63I8hVStS6W5c35Qk=";
   };
 
-  vendorHash = "sha256-lBHX6reFEEbKcnf+TzuT5l7SsyVWoCA6HbkkL9UPwrg=";
+  vendorHash = "sha256-zd5rh2RRbsrheLcgJUf51Krm1UxvK/dWuce5e5R6LBE=";
 
   ldflags = [
     "-s"

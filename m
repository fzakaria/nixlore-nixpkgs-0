From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] improv-setup: 1.0.0 -> 1.1.0
Date: Thu, 07 Aug 2025 23:56:11 +0000
Message-ID: <431887.patch.68621945fa87@nixpkgs.nixlore.dev>
In-Reply-To: <431887@nixpkgs.nixlore.dev>
References: <431887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431887/commits/68621945fa8796b3cbb1fa62f680994eed8662e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/improv-setup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/improv-setup/package.nix b/pkgs/by-name/im/improv-setup/package.nix
index 9e0948754846..a3756a82672f 100644
--- a/pkgs/by-name/im/improv-setup/package.nix
+++ b/pkgs/by-name/im/improv-setup/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "improv-setup";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitea {
     domain = "git.clerie.de";
     owner = "clerie";
     repo = "improv-setup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3vF8StD2qk3S87Rw7hphmIW2udlFK9e4YQfHF12yFwI=";
+    hash = "sha256-N/HMvyZfWuxzNg0IDvyNVJiNBh7gb+v38mjVYmt2vw4=";
   };
 
-  cargoHash = "sha256-H2X1hpynOIZOHBx8nZz09Yr4zk/7Ikn6TNhx3cCmOuA=";
+  cargoHash = "sha256-vv7i+RsOjYaVWLmyBcvYNdiKsPOP4GyKyWAYB718Liw=";
 
   passthru.updateScript = nix-update-script { };
 

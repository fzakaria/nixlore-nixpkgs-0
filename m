From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcl: 0.12.10 -> 0.13.0
Date: Sun, 04 Oct 2026 14:49:33 +0000
Message-ID: <570172.patch.f8a55398ff52@nixpkgs.nixlore.dev>
In-Reply-To: <570172@nixpkgs.nixlore.dev>
References: <570172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570172/commits/f8a55398ff52dece52293c389a782165e9e155f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
index 0e9c5ea7c565..a876baf2bee1 100644
--- a/pkgs/by-name/kc/kcl/package.nix
+++ b/pkgs/by-name/kc/kcl/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kcl";
-  version = "0.12.10";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "kcl-lang";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-OLoKEfY2vHeMqTSfHnUcnaktFABcEDLcUtZpTlNtZ6M=";
+    hash = "sha256-YVBl4z7Yg2G9zOoweeZvlJLX7ihDDursg85lVqbOZb8=";
   };
 
-  vendorHash = "sha256-vXOXkGkD1U0DlCLpg7UBzA2eQDJpI3r8wlIhQ0S/Qgo=";
+  vendorHash = "sha256-X0kjrm3lu+s7IIhkxFN/9XO/tu5ei3ZxAGxrkKAPoaE=";
 
   subPackages = [ "cmd/kcl" ];
 

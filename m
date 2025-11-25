From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarr: 2.5 -> 2.6
Date: Tue, 25 Nov 2025 10:35:57 +0000
Message-ID: <464878.patch.1460a3b6744d@nixpkgs.nixlore.dev>
In-Reply-To: <464878@nixpkgs.nixlore.dev>
References: <464878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464878/commits/1460a3b6744d121ba7e6863af2708fe2e3f88592
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yarr/package.nix b/pkgs/by-name/ya/yarr/package.nix
index 1968875a61e6..9addf8c5857c 100644
--- a/pkgs/by-name/ya/yarr/package.nix
+++ b/pkgs/by-name/ya/yarr/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule rec {
   pname = "yarr";
-  version = "2.5";
+  version = "2.6";
 
   src = fetchFromGitHub {
     owner = "nkanaev";
     repo = "yarr";
     rev = "v${version}";
-    hash = "sha256-yII0KV4AKIS1Tfhvj588O631JDArnr0/30rNynTSwzk=";
+    hash = "sha256-D/049qH6CFNL7MY5e54guA9i84pbAwGf2UPHnVQWCkU=";
   };
 
   vendorHash = null;

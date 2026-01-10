From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hd-idle: 1.21 -> 1.22
Date: Sat, 10 Jan 2026 12:36:59 +0000
Message-ID: <478722.patch.cc44b90e0bb5@nixpkgs.nixlore.dev>
In-Reply-To: <478722@nixpkgs.nixlore.dev>
References: <478722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478722/commits/cc44b90e0bb53b5270507e741dd8a44ef99fdd87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hd-idle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hd/hd-idle/package.nix b/pkgs/by-name/hd/hd-idle/package.nix
index 6c1b514017d6..7e1194b087a9 100644
--- a/pkgs/by-name/hd/hd-idle/package.nix
+++ b/pkgs/by-name/hd/hd-idle/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "hd-idle";
-  version = "1.21";
+  version = "1.22";
 
   src = fetchFromGitHub {
     owner = "adelolmo";
     repo = "hd-idle";
     rev = "v${version}";
-    sha256 = "sha256-WHJcysTN9LHI1WnDuFGTyTirxXirpLpJIeNDj4sZGY0=";
+    sha256 = "sha256-Q9EMRXzJTkPMMvehrIyiowytjKNfovtiSH4sAO6fzIo=";
   };
 
   vendorHash = null;

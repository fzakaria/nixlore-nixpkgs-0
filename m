From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-vault: 1.3.9 -> 1.3.11
Date: Mon, 30 Nov 2026 05:51:43 +0000
Message-ID: <595398.patch.aed43dc6a9db@nixpkgs.nixlore.dev>
In-Reply-To: <595398@nixpkgs.nixlore.dev>
References: <595398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595398/commits/aed43dc6a9db2b0f4e01d02067027c5dfe3cfaa8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-vault/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/ssh-vault/package.nix b/pkgs/by-name/ss/ssh-vault/package.nix
index 9179f580b8e9..86c9333f1dcd 100644
--- a/pkgs/by-name/ss/ssh-vault/package.nix
+++ b/pkgs/by-name/ss/ssh-vault/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ssh-vault";
-  version = "1.3.9";
+  version = "1.3.11";
 
   src = fetchFromGitHub {
     owner = "ssh-vault";
     repo = "ssh-vault";
     tag = finalAttrs.version;
-    hash = "sha256-PyyNDrALWDSgyuHg8apXP5O4KxvCZgTMdVzpfWmr4XI=";
+    hash = "sha256-zl2URg8RhJRvjxKXdmj0rfdOyuTnuhLEiq+Dyo3ikYE=";
   };
 
-  cargoHash = "sha256-yoAlrPOdgbJA6Y0mBKDEzPrayHZuhgMX7/ant+0PhaY=";
+  cargoHash = "sha256-v9I8tE9m9FUhnb2ZwARdh5+JTfWMkTBAgCmgScAN0G8=";
 
   nativeBuildInputs = [ pkg-config ];
 

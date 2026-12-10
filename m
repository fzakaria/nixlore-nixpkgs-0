From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-vault: 1.3.11 -> 1.4.0
Date: Thu, 10 Dec 2026 07:14:45 +0000
Message-ID: <600194.patch.fb8f63cae2b1@nixpkgs.nixlore.dev>
In-Reply-To: <600194@nixpkgs.nixlore.dev>
References: <600194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600194/commits/fb8f63cae2b11792c86feb658cfd9e49e8a06179
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-vault/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/ssh-vault/package.nix b/pkgs/by-name/ss/ssh-vault/package.nix
index 86c9333f1dcd..ee0d3554e567 100644
--- a/pkgs/by-name/ss/ssh-vault/package.nix
+++ b/pkgs/by-name/ss/ssh-vault/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ssh-vault";
-  version = "1.3.11";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "ssh-vault";
     repo = "ssh-vault";
     tag = finalAttrs.version;
-    hash = "sha256-zl2URg8RhJRvjxKXdmj0rfdOyuTnuhLEiq+Dyo3ikYE=";
+    hash = "sha256-XQfArKG2gxK4+Mg++MdNZZgoAP7bv7NlhcWt/8oQ18M=";
   };
 
-  cargoHash = "sha256-v9I8tE9m9FUhnb2ZwARdh5+JTfWMkTBAgCmgScAN0G8=";
+  cargoHash = "sha256-JIThLc0gUQaLsMWT28Numow2u1+xOzATZ3jj8CVsxjo=";
 
   nativeBuildInputs = [ pkg-config ];
 

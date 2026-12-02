From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.systems: correct rustc target for x86_64-embedded
Date: Wed, 02 Dec 2026 14:36:35 +0000
Message-ID: <596640.patch.da3de0f926aa@nixpkgs.nixlore.dev>
In-Reply-To: <596640@nixpkgs.nixlore.dev>
References: <596640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596640/commits/da3de0f926aa9e3a8fef744b80ae4d2fbe311879
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 1e6b56c90211..58ecbcf5587a 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -281,6 +281,7 @@ rec {
 
   x86_64-embedded = {
     config = "x86_64-elf";
+    rust.rustcTarget = "x86_64-unknown-none";
   };
 
   microblaze-embedded = {

From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rust: 1.99.1 -> 1.100.0
Date: Tue, 10 Nov 2026 13:31:54 +0000
Message-ID: <586088.patch.aa67c8e12349@nixpkgs.nixlore.dev>
In-Reply-To: <586088@nixpkgs.nixlore.dev>
References: <586088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586088/commits/aa67c8e123495de5c9a73f475ef3d1779767c2a9
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blog: https://blog.rust-lang.org/releases/1.100.0
changelog: https://github.com/rust-lang/rust/releases/tag/1.100.0
diff: https://github.com/rust-lang/rust/compare/1.99.1...1.100.0

never say never <3
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26030c2a16f6..d10767969446 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3692,14 +3692,14 @@ with pkgs;
 
   rust_1_99 = callPackage ../development/compilers/rust/1_99.nix { };
   rust_1_100 = callPackage ../development/compilers/rust/1_100.nix { };
-  rust = rust_1_99;
+  rust = rust_1_100;
 
   mrustc = callPackage ../development/compilers/mrustc { };
   mrustc-bootstrap = callPackage ../development/compilers/mrustc/bootstrap.nix { };
 
   rustPackages_1_99 = rust_1_99.packages.stable;
   rustPackages_1_100 = rust_1_100.packages.stable;
-  rustPackages = rustPackages_1_99;
+  rustPackages = rustPackages_1_100;
 
   inherit (rustPackages)
     cargo

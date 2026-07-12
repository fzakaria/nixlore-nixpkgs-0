From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] dotnetCorePackages.*: drop obsolete `broken`
Date: Sun, 12 Jul 2026 22:01:52 +0000
Message-ID: <541220.patch.572ae8d9e833@nixpkgs.nixlore.dev>
In-Reply-To: <541220@nixpkgs.nixlore.dev>
References: <541220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541220/commits/572ae8d9e833cfb42196d3916ca3b88ff0d89bd1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/source/vmr.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
index c832c28abcb0..597e89134045 100644
--- a/pkgs/development/compilers/dotnet/source/vmr.nix
+++ b/pkgs/development/compilers/dotnet/source/vmr.nix
@@ -541,8 +541,5 @@ stdenv.mkDerivation {
       "aarch64-linux"
       "aarch64-darwin"
     ];
-    # build deadlocks intermittently on rosetta
-    # https://github.com/dotnet/runtime/issues/111628
-    broken = stdenv.hostPlatform.system == "x86_64-darwin";
   };
 }

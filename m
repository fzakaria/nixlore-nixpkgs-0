From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] redumper: enable strictDeps
Date: Sun, 31 May 2026 03:55:58 +0000
Message-ID: <526210.patch.109d6f6f670e@nixpkgs.nixlore.dev>
In-Reply-To: <526210@nixpkgs.nixlore.dev>
References: <526210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526210/commits/109d6f6f670ebc8748acc1ca558ae25666d360d7
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index 53c7185fd567..bff9199f9c20 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -18,6 +18,8 @@ llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3J+/v8Rhu5yT+MgAxcNBiHLAPAcNWc/YJXxFMgOZnPs=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     ninja

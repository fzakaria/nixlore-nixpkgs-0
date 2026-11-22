From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bencher-cli: 0.6.16 -> 0.6.17
Date: Sun, 22 Nov 2026 16:02:19 +0000
Message-ID: <591773.patch.f5d1834e7ecb@nixpkgs.nixlore.dev>
In-Reply-To: <591773@nixpkgs.nixlore.dev>
References: <591773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591773/commits/f5d1834e7ecbf5e90db97abc0a8e21ed0a71ff04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bencher-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bencher-cli/package.nix b/pkgs/by-name/be/bencher-cli/package.nix
index 09f8809b44ba..91d0c15e22f8 100644
--- a/pkgs/by-name/be/bencher-cli/package.nix
+++ b/pkgs/by-name/be/bencher-cli/package.nix
@@ -11,17 +11,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bencher-cli";
-  version = "0.6.16";
+  version = "0.6.17";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bencherdev";
     repo = "bencher";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-00ciVT9j50DAf+W7h2uSeb9KOErrzzLtal2qMvxYzzw=";
+    hash = "sha256-UNB0hYMuipHslLu4gItT3TDrKvH3aVa80T6CYPv4eOc=";
   };
 
-  cargoHash = "sha256-nXP175Ix8YOEAgHBJzq+QvandMcN1AMgdNpt+5MRqi4=";
+  cargoHash = "sha256-Iy68RcNmS93F24EHv4ChTAobSUqO0r+m6Ie00rli3BE=";
 
   nativeBuildInputs = [
     pkg-config

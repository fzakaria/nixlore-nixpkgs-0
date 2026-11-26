From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-procps: 0.0.1-unstable-2026-10-29 -> 0.0.1-unstable-2026-11-25
Date: Thu, 26 Nov 2026 15:14:55 +0000
Message-ID: <593680.patch.1edf946fbdc9@nixpkgs.nixlore.dev>
In-Reply-To: <593680@nixpkgs.nixlore.dev>
References: <593680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593680/commits/1edf946fbdc9adf3e608d87f222a9d258eb27969
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-procps/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-procps/package.nix b/pkgs/by-name/uu/uutils-procps/package.nix
index ce825af78444..22cfce648724 100644
--- a/pkgs/by-name/uu/uutils-procps/package.nix
+++ b/pkgs/by-name/uu/uutils-procps/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-procps";
-  version = "0.0.1-unstable-2026-10-29";
+  version = "0.0.1-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "procps";
-    rev = "e697667b3f758803e38d8ab4c8f912171beca602";
-    hash = "sha256-fIlYq3exg8+d2xaldj6siK+j0A3buISBHfPagguCwSk=";
+    rev = "bd23a8a5dcf4e3f301696f97f2b508818d3efc6c";
+    hash = "sha256-/8/YRUOV+fERpfxY2fWoZh+wAvbv2j97oNZRrpKEZTk=";
   };
 
-  cargoHash = "sha256-0HjYZKTDkvMf10GIf2tOLIwQaK92JFbp/i7Sev9wu18=";
+  cargoHash = "sha256-rn7LBAFJ+O7BhUp+K8NO50mIPV8bciy6nkX8qGkJwNo=";
 
   cargoBuildFlags = [ "--workspace" ];
 

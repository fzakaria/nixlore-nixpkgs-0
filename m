From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtui: 3.0.1 -> 3.1.1
Date: Fri, 30 Oct 2026 09:50:21 +0000
Message-ID: <580899.patch.425cdea53951@nixpkgs.nixlore.dev>
In-Reply-To: <580899@nixpkgs.nixlore.dev>
References: <580899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580899/commits/425cdea53951e9b4cbf482ad296819b4ab4c474a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dt/dtui/package.nix b/pkgs/by-name/dt/dtui/package.nix
index 0f00cce5ce6a..f7613ed4bde7 100644
--- a/pkgs/by-name/dt/dtui/package.nix
+++ b/pkgs/by-name/dt/dtui/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dtui";
-  version = "3.0.1";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "Troels51";
     repo = "dtui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bAg9FFoKXb6YClNQRhR7Z/MhnPkJ8r7/xM6SghaH2hU=";
+    hash = "sha256-vt9PVJtzRFBBlZ0tggs4Q0pBiojr5V1wABS7sfAAw90=";
   };
 
-  cargoHash = "sha256-qiFxN0bG3pUWOKKM0gHMmxjZZvqZXYYDeUuRI/V9YbM=";
+  cargoHash = "sha256-QKnupGJWYq7Q77sP7HVMBmQihaSouNJFGOkDXhH5rL4=";
 
   nativeBuildInputs = [
     pkg-config

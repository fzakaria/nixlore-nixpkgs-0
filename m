From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirpstack-packet-multiplexer: 4.0.0 -> 4.0.1
Date: Sun, 30 Aug 2026 12:46:36 +0000
Message-ID: <558015.patch.fc9c488a1130@nixpkgs.nixlore.dev>
In-Reply-To: <558015@nixpkgs.nixlore.dev>
References: <558015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558015/commits/fc9c488a1130fb0ac8b40cdf04d5ed4e07c96710
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix b/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix
index a568e22de12c..a87e8f11759a 100644
--- a/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix
+++ b/pkgs/by-name/ch/chirpstack-packet-multiplexer/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "chirpstack-packet-multiplexer";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "chirpstack";
     repo = "chirpstack-packet-multiplexer";
     tag = "v${version}";
-    hash = "sha256-BMlfYYt3fS3bOZulLqT9QRIZS0T4r/u9Y2VnQdI0oF0=";
+    hash = "sha256-GZygrejsenunkPlvejbi0MEIw226hrcbEYoBCRPQXMM=";
   };
 
-  cargoHash = "sha256-8HyIrViGKVldlA66k1fz+iHJ+ZdsGi1AqGQtxo8WLFQ=";
+  cargoHash = "sha256-DUPhgDfJQ6BhhgiBhYr6qtO8hjB1KcOXlFSbvjo1PHk=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 

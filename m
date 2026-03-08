From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kestrel: 1.0.2 -> 1.0.3
Date: Sun, 08 Mar 2026 01:33:04 +0000
Message-ID: <497759.patch.1bff75ab1bd4@nixpkgs.nixlore.dev>
In-Reply-To: <497759@nixpkgs.nixlore.dev>
References: <497759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497759/commits/1bff75ab1bd460f0aa1afe52277df47ce447f7af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kestrel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/kestrel/package.nix b/pkgs/by-name/ke/kestrel/package.nix
index 6d1ec1eeca0d..bc8b9c23ef6c 100644
--- a/pkgs/by-name/ke/kestrel/package.nix
+++ b/pkgs/by-name/ke/kestrel/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kestrel";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "finfet";
     repo = "kestrel";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-bKQBOk9yUqgnufRyyqXatsRHpesbM49rAkz0dD5XE80=";
+    hash = "sha256-sDTjlR2XRZn5zq7l1Vul658OVT2431oaJjibfGg0/lA=";
   };
 
-  cargoHash = "sha256-cwEHxbRFdOLmQy0FS4U6g785szMWISe6vkXvtj4VwPs=";
+  cargoHash = "sha256-8+V9RaEFrU+ZLIqYX/9ipjJ+nM6L6B614Qghm75douw=";
 
   nativeBuildInputs = [
     installShellFiles

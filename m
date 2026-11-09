From: "Red_M" <git@red-m.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alcom: add aws-lc to buildInputs
Date: Mon, 09 Nov 2026 09:53:18 +0000
Message-ID: <585353.patch.a606e9d6a540@nixpkgs.nixlore.dev>
In-Reply-To: <585353@nixpkgs.nixlore.dev>
References: <585353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585353/commits/a606e9d6a5400ceaafafc674e5f67771b9def1de
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alcom/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index 0bba99f70f15..8fe83f9ed0f0 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -1,4 +1,5 @@
 {
+  aws-lc,
   cargo-about,
   cargo-tauri,
   fetchFromGitHub,
@@ -39,6 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [

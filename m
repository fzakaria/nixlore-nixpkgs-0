From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-plz: 0.3.172 -> 0.4.1
Date: Sun, 25 Oct 2026 23:44:50 +0000
Message-ID: <579020.patch.af2fb0818de8@nixpkgs.nixlore.dev>
In-Reply-To: <579020@nixpkgs.nixlore.dev>
References: <579020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579020/commits/af2fb0818de89c33fd2849d3db1cbca994064494
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/release-plz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/release-plz/package.nix b/pkgs/by-name/re/release-plz/package.nix
index 8cc621d1b005..a2ad231101e0 100644
--- a/pkgs/by-name/re/release-plz/package.nix
+++ b/pkgs/by-name/re/release-plz/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "release-plz";
-  version = "0.3.172";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "release-plz";
     repo = "release-plz";
     rev = "release-plz-v${finalAttrs.version}";
-    hash = "sha256-CoEw+kM+wGQM1mQi0a+VLupgY2JuKwX2fhPqHb5o8oQ=";
+    hash = "sha256-DcjWGKs9PUmTojeDUZkvtAMTroSlBL6lNZwOJT8VsiY=";
   };
 
-  cargoHash = "sha256-28UqnjX/VrGJxNuo5B0SMAtuwzpjHHktCe2CZ/k4ECs=";
+  cargoHash = "sha256-GYQ+GC0eZ6EzugwyEcZMwt9SZ0aYlQr2BFfUjjyqiB4=";
 
   nativeBuildInputs = [
     installShellFiles

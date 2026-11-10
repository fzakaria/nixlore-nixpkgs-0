From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hk: fix build with system aws-lc
Date: Tue, 10 Nov 2026 06:45:03 +0000
Message-ID: <585947.patch.2a0ed04bc251@nixpkgs.nixlore.dev>
In-Reply-To: <585947@nixpkgs.nixlore.dev>
References: <585947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585947/commits/2a0ed04bc251d10e4156499575f72c1337f16956
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hk/hk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
index f2551b3da13b..7a05b3f5aefd 100644
--- a/pkgs/by-name/hk/hk/package.nix
+++ b/pkgs/by-name/hk/hk/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   pkl,
   python3,
+  aws-lc,
   libgit2,
   openssl,
   cacert,
@@ -40,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     libgit2
     openssl
   ];

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amdsmi: 7.2.1 -> 7.2.2
Date: Wed, 15 Apr 2026 12:26:03 +0000
Message-ID: <510286.patch.2f0a3b1f4ce4@nixpkgs.nixlore.dev>
In-Reply-To: <510286@nixpkgs.nixlore.dev>
References: <510286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510286/commits/2f0a3b1f4ce45f9a68c264c00d91752525ea287d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/amdsmi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/amdsmi/default.nix b/pkgs/development/rocm-modules/amdsmi/default.nix
index b7f1b7fa0a74..584b862bf044 100644
--- a/pkgs/development/rocm-modules/amdsmi/default.nix
+++ b/pkgs/development/rocm-modules/amdsmi/default.nix
@@ -21,7 +21,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amdsmi";
-  version = "7.2.1";
+  version = "7.2.2";
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";

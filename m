From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firejail: 0.9.82 -> 0.9.82.2
Date: Sat, 14 Nov 2026 07:44:12 +0000
Message-ID: <588006.patch.79be15c050e7@nixpkgs.nixlore.dev>
In-Reply-To: <588006@nixpkgs.nixlore.dev>
References: <588006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588006/commits/79be15c050e76ca827fadc65551863985ec95b57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firejail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firejail/package.nix b/pkgs/by-name/fi/firejail/package.nix
index 95ceaf759275..939b5a2bfd07 100644
--- a/pkgs/by-name/fi/firejail/package.nix
+++ b/pkgs/by-name/fi/firejail/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "firejail";
-  version = "0.9.82";
+  version = "0.9.82.2";
 
   src = fetchFromGitHub {
     owner = "netblue30";
     repo = "firejail";
     rev = finalAttrs.version;
-    sha256 = "sha256-kU0C/de4HjhKSbQ2bu46WT8kp5EbdRaEn4S/mPqGRY8=";
+    sha256 = "sha256-wxpSw5smOW4vm+Pz3zRUO4ULwkx1YrLQvoi5RiQ3GY8=";
   };
 
   nativeBuildInputs = [

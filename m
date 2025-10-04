From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libserdes: 7.9.2 -> 8.0.1
Date: Sat, 04 Oct 2025 18:43:59 +0000
Message-ID: <448594.patch.74ef05d5afb8@nixpkgs.nixlore.dev>
In-Reply-To: <448594@nixpkgs.nixlore.dev>
References: <448594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448594/commits/74ef05d5afb80b93d6342c8ba17a6bfca97f7e6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libserdes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libserdes/package.nix b/pkgs/by-name/li/libserdes/package.nix
index b735b084f286..ca7cb36d34c5 100644
--- a/pkgs/by-name/li/libserdes/package.nix
+++ b/pkgs/by-name/li/libserdes/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libserdes";
-  version = "7.9.2";
+  version = "8.0.1";
 
   src = fetchFromGitHub {
     owner = "confluentinc";
     repo = "libserdes";
     rev = "v${version}";
-    hash = "sha256-rg4SWa9nIDT6JrnnCDwdiFE1cvpUn0HWHn+bPkXMHQ4=";
+    hash = "sha256-zEBJD7DOhpxfkAPypCZhygA6uaXIdK4yXZtDiuGA5Yg=";
   };
 
   outputs = [

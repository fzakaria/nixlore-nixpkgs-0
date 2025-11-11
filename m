From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-vault: 7.6.5 -> 7.7.9
Date: Tue, 11 Nov 2025 23:53:50 +0000
Message-ID: <460804.patch.c7b2e93b23b3@nixpkgs.nixlore.dev>
In-Reply-To: <460804@nixpkgs.nixlore.dev>
References: <460804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460804/commits/c7b2e93b23b372247b04941f8727f309a1e2a947
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-vault/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-vault/package.nix b/pkgs/by-name/aw/aws-vault/package.nix
index 9ef03bb306d8..09407fa954bc 100644
--- a/pkgs/by-name/aw/aws-vault/package.nix
+++ b/pkgs/by-name/aw/aws-vault/package.nix
@@ -9,16 +9,16 @@
 }:
 buildGoModule rec {
   pname = "aws-vault";
-  version = "7.6.5";
+  version = "7.7.9";
 
   src = fetchFromGitHub {
     owner = "ByteNess";
     repo = "aws-vault";
     rev = "v${version}";
-    hash = "sha256-2Z3gh4F29v04pV5hz4XEn1GZFLjXMBnbBghGKczoCBk=";
+    hash = "sha256-+3hd3nSEm11GrxI0d7ie7q3aaXi/omkQrbClHUdi3Ws=";
   };
 
-  vendorHash = "sha256-nzeNwiNiDXBO9fwMVlc09Ulj/SPzxV+vrMb70PB5N+8=";
+  vendorHash = "sha256-on9cydloRM2lWHNiMXbImU8K1OYytsVJ5fJtIwaqiUk=";
   nativeBuildInputs = [
     installShellFiles
     makeWrapper

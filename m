From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moq: 0.8.0 -> 0.8.1
Date: Fri, 16 Oct 2026 14:22:50 +0000
Message-ID: <574859.patch.f59ecb6d064c@nixpkgs.nixlore.dev>
In-Reply-To: <574859@nixpkgs.nixlore.dev>
References: <574859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574859/commits/f59ecb6d064cee62feb4ec4e1a58cf4c675e5f34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moq/package.nix b/pkgs/by-name/mo/moq/package.nix
index f5a1f0c48632..28a5197b0afa 100644
--- a/pkgs/by-name/mo/moq/package.nix
+++ b/pkgs/by-name/mo/moq/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "moq";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "matryer";
     repo = "moq";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-lIYRzDzZ/p74ZBTVViuPTfexZZgkpFK4wcjh9D/DoMc=";
+    sha256 = "sha256-eVUqGAbNfLyL6ZKtVTwBJNeQ/SasgKZi/S0nGEqYBO4=";
   };
 
-  vendorHash = "sha256-v1EImmEZGNE1RVT1ZRRgkcGD/gtZZky6E9LRtmRUyJM=";
+  vendorHash = "sha256-6mDFR6QZomBhlBOKmqTFlv5LlbE2upj99HMP0O5SzIk=";
 
   subPackages = [ "." ];
 

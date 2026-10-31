From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsnet: 0.8.1 -> 1.0.0
Date: Sat, 31 Oct 2026 16:46:27 +0000
Message-ID: <581468.patch.0c0642fe2290@nixpkgs.nixlore.dev>
In-Reply-To: <581468@nixpkgs.nixlore.dev>
References: <581468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581468/commits/0c0642fe2290c60cdd1e966d3f4e5381c19d630d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsnet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ds/dsnet/package.nix b/pkgs/by-name/ds/dsnet/package.nix
index 07b9a7aaed98..9cd008a895c2 100644
--- a/pkgs/by-name/ds/dsnet/package.nix
+++ b/pkgs/by-name/ds/dsnet/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dsnet";
-  version = "0.8.1";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "naggie";
     repo = "dsnet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CKDtILZMWFeSU5nTSguM2fi0BCFdvR2LqELIZ6LYOMk=";
+    hash = "sha256-oiJ0JAbGkhAQq25lqqz2YyQLrEwPZ6sy7KTa5q3m+/0=";
   };
   vendorHash = "sha256-Q2Ipj9yZ+/GUBEmDvgwFLLww7EXnbvdvj/shGQnh1G8=";
 

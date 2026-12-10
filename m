From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kor: 0.7.1 -> 0.7.2
Date: Thu, 10 Dec 2026 18:45:37 +0000
Message-ID: <600458.patch.152475ec3ffc@nixpkgs.nixlore.dev>
In-Reply-To: <600458@nixpkgs.nixlore.dev>
References: <600458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600458/commits/152475ec3ffc0f6295907f269840195c25227ed7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kor/package.nix b/pkgs/by-name/ko/kor/package.nix
index 6292ff3d47c3..d7eb22fbfe8e 100644
--- a/pkgs/by-name/ko/kor/package.nix
+++ b/pkgs/by-name/ko/kor/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kor";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "yonahd";
     repo = "kor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qP6uFuykDZoYhDjVrB1KYDA878AfHPNWOazdo77CQUs=";
+    hash = "sha256-7PgyqwyzgTpaxja4fAgltpxCa+vNkv4mvTA81J2aK80=";
   };
 
-  vendorHash = "sha256-3xcIrSm4BQ2AgwEr8X9q0W9RHscbgegzunUQV/Pb6Wo=";
+  vendorHash = "sha256-XPqYpNiUv1I3Ghj4UKyE6TJVaTVHXq/+JXt7A5uXDPI=";
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 

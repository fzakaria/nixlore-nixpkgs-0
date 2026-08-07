From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] i3-auto-layout: fix version date
Date: Fri, 07 Aug 2026 01:27:00 +0000
Message-ID: <550063.patch.d72c0aee1eed@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/d72c0aee1eed7187c0d2dee60a0aff23613b7133
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/chmln/i3-auto-layout/commit/9e41eb3891991c35b7d35c9558e788899519a983 was made at 2022-03-29
---
 pkgs/by-name/i3/i3-auto-layout/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3-auto-layout/package.nix b/pkgs/by-name/i3/i3-auto-layout/package.nix
index 754b502d8372..8328823f8f14 100644
--- a/pkgs/by-name/i3/i3-auto-layout/package.nix
+++ b/pkgs/by-name/i3/i3-auto-layout/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "i3-auto-layout";
-  version = "unstable-2022-05-29";
+  version = "unstable-2022-03-29";
 
   src = fetchFromGitHub {
     owner = "chmln";

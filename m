From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] ffmpreg: fix version date
Date: Fri, 07 Aug 2026 01:27:05 +0000
Message-ID: <550063.patch.d570f798a356@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/d570f798a3560f42ec3e038a9a386f1e8c998014
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/yazaldefilimone/ffmpreg/commit/a6fca970b98357ccd275acd797673ef7cf4ca02f was made at 2026-01-30
---
 pkgs/by-name/ff/ffmpreg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ff/ffmpreg/package.nix b/pkgs/by-name/ff/ffmpreg/package.nix
index 6d2161b71e7a..e7eb2f7da2da 100644
--- a/pkgs/by-name/ff/ffmpreg/package.nix
+++ b/pkgs/by-name/ff/ffmpreg/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "ffmpreg";
-  version = "0.1.2-unstable-2026-03-25";
+  version = "0.1.2-unstable-2026-01-30";
 
   src = fetchFromGitHub {
     owner = "yazaldefilimone";

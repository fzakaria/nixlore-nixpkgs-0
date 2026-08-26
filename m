From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] diamond: 2.1.16 -> 2.2.5
Date: Wed, 26 Aug 2026 19:13:17 +0000
Message-ID: <556811.patch.04e101c6ac6c@nixpkgs.nixlore.dev>
In-Reply-To: <556811@nixpkgs.nixlore.dev>
References: <556811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556811/commits/04e101c6ac6cc4cf07704c4d7b159b4c2bcc4e75
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/bbuchfink/diamond/releases/tag/v2.2.5
* diff: https://github.com/bbuchfink/diamond/compare/v2.1.16...v2.2.5

Related to: #556800
---
 pkgs/by-name/di/diamond/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diamond/package.nix b/pkgs/by-name/di/diamond/package.nix
index 97e8045814c3..5d08fc9d5c37 100644
--- a/pkgs/by-name/di/diamond/package.nix
+++ b/pkgs/by-name/di/diamond/package.nix
@@ -3,18 +3,18 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  zlib,
+  zlib
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "diamond";
-  version = "2.1.16";
+  version = "2.2.5";
 
   src = fetchFromGitHub {
     owner = "bbuchfink";
     repo = "diamond";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/rSnyOlQ7PWMpoX8vojOmD73jrvIDLjT5LOB7MyTnMo=";
+    hash = "sha256-qt9oNHru1qBwrcncqvQzjinWGfFW0jexOqHWCWHiWX0=";
   };
 
   nativeBuildInputs = [ cmake ];

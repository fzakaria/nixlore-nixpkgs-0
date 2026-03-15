From: =?utf-8?q?Art=C3=A9mis?= <git@artemix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpm: 1.1.0 -> 1.2.0
Date: Sun, 15 Mar 2026 11:12:39 +0000
Message-ID: <500041.patch.67c1f597b10b@nixpkgs.nixlore.dev>
In-Reply-To: <500041@nixpkgs.nixlore.dev>
References: <500041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500041/commits/67c1f597b10b81ffbe94cbb1b5dec537132ae102
X-GitHub-Login: Arteneko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/janet/jpm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/janet/jpm.nix b/pkgs/development/interpreters/janet/jpm.nix
index 9e4cdea603b2..be7b1ed40671 100644
--- a/pkgs/development/interpreters/janet/jpm.nix
+++ b/pkgs/development/interpreters/janet/jpm.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "jpm";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "janet-lang";
     repo = "jpm";
     rev = "v${version}";
-    sha256 = "sha256-lPB4jew6RkJlDp8xOQ4YA9MkgLBImaBHcvv4WF/sLRc=";
+    sha256 = "sha256-3WmIXJhmrZyr7SYFkEcYC3YYBJtq8Uavo6PjLVXA3Bs=";
   };
 
   # `auto-shebangs true` gives us a shebang line that points to janet inside the

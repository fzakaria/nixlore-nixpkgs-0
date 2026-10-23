From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] aws-c-event-stream: 0.7.0 -> 1.0.0
Date: Fri, 23 Oct 2026 21:43:11 +0000
Message-ID: <578061.patch.526296e884e2@nixpkgs.nixlore.dev>
In-Reply-To: <578061@nixpkgs.nixlore.dev>
References: <578061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578061/commits/526296e884e279e42b728fa884d76ced7b14e25e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 49146d4ab01272c8eb6778fa291412564d76e151)
---
 pkgs/by-name/aw/aws-c-event-stream/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-c-event-stream/package.nix b/pkgs/by-name/aw/aws-c-event-stream/package.nix
index ff256663b18b..5d3cba750e9f 100644
--- a/pkgs/by-name/aw/aws-c-event-stream/package.nix
+++ b/pkgs/by-name/aw/aws-c-event-stream/package.nix
@@ -15,13 +15,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-c-event-stream";
   # nixpkgs-update: no auto update
-  version = "0.7.0";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-event-stream";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jMtLJjKC7TuNZ0c0Nc3+KRh226RBl0omkiKNXXBltoc=";
+    hash = "sha256-J8bcDIK6rEM2AyhTiRvPA2ikbv8gfDxEY8izuKLBNac=";
   };
 
   nativeBuildInputs = [ cmake ];

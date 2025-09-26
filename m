From: "Ming-Chuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita: 5.2.11 -> 5.2.13
Date: Fri, 26 Sep 2025 18:02:18 +0000
Message-ID: <446415.patch.c307382d25d0@nixpkgs.nixlore.dev>
In-Reply-To: <446415@nixpkgs.nixlore.dev>
References: <446415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446415/commits/c307382d25d0b2e7f6c7019438cef565cbd6f21d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 315ff2a43b34ebbad6c600b692c8bcc98f8c97e0)
---
 pkgs/applications/graphics/krita/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
index 0e70e0451eac..c3ee02c14c1a 100644
--- a/pkgs/applications/graphics/krita/default.nix
+++ b/pkgs/applications/graphics/krita/default.nix
@@ -1,7 +1,7 @@
 { callPackage, ... }:
 
 callPackage ./generic.nix {
-  version = "5.2.11";
+  version = "5.2.13";
   kde-channel = "stable";
-  hash = "sha256-Gawkagbpb3+De1fy5bGr1R3QnwyUjfcHfgizstNgxQ8=";
+  hash = "sha256-y5CUMMmeK/EGhPHBPXaHZpHuYlctmqpU1wWJMflhVTE=";
 }

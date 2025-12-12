From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita: 5.2.13 -> 5.2.14
Date: Fri, 12 Dec 2025 20:25:26 +0000
Message-ID: <470236.patch.e0ad78bcb2dd@nixpkgs.nixlore.dev>
In-Reply-To: <470236@nixpkgs.nixlore.dev>
References: <470236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470236/commits/e0ad78bcb2dda70dbd10de14e165e6fc5854c320
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9af7a8f3c33f3c70ecb15c6bdf93a7de121b5e63)
---
 pkgs/by-name/kr/krita/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kr/krita/default.nix b/pkgs/by-name/kr/krita/default.nix
index c3ee02c14c1a..c125d04f544f 100644
--- a/pkgs/by-name/kr/krita/default.nix
+++ b/pkgs/by-name/kr/krita/default.nix
@@ -1,7 +1,7 @@
 { callPackage, ... }:
 
 callPackage ./generic.nix {
-  version = "5.2.13";
+  version = "5.2.14";
   kde-channel = "stable";
-  hash = "sha256-y5CUMMmeK/EGhPHBPXaHZpHuYlctmqpU1wWJMflhVTE=";
+  hash = "sha256-VWkAcmwv8U5g97rB6OkVAQDyzZJmnKXcdKxYUe+sKIc=";
 }

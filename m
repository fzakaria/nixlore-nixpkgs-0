From: "qr243vbi" <qr243vbi@atomicmail.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update package.nix
Date: Thu, 02 Apr 2026 02:54:00 +0000
Message-ID: <505890.patch.461fa7e67060@nixpkgs.nixlore.dev>
In-Reply-To: <505890@nixpkgs.nixlore.dev>
References: <505890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505890/commits/461fa7e67060f2d5561a5efc9a4604d0a209ed3e
X-GitHub-Login: qr243vbi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nekobox/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/nekobox/package.nix b/pkgs/by-name/ne/nekobox/package.nix
index 061998dbe349..3d22c31b7538 100644
--- a/pkgs/by-name/ne/nekobox/package.nix
+++ b/pkgs/by-name/ne/nekobox/package.nix
@@ -3,6 +3,7 @@
 , automake ? import <nixpkgs> {}.automake
 , autoconf ? import <nixpkgs> {}.autoconf
 , libtool ? import <nixpkgs> {}.libtool
+, lib ? import <nixpkgs> {}.lib
 , bash ? import <nixpkgs> {}.bash
 , makeWrapper ? import <nixpkgs> {}.makeWrapper
 , pkgs ? import <nixpkgs> {}

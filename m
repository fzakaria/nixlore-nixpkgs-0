From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libsForQt5.qtfeedback: fix invalid unstable version scheme
Date: Sun, 04 Oct 2026 14:20:48 +0000
Message-ID: <570155.patch.31e1359299f4@nixpkgs.nixlore.dev>
In-Reply-To: <570155@nixpkgs.nixlore.dev>
References: <570155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570155/commits/31e1359299f4cf37af37cf5cb5a7fbeccecfd5df
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/development/libraries/qtfeedback/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qtfeedback/default.nix b/pkgs/development/libraries/qtfeedback/default.nix
index 8eb1e9bdd0eb..aa653bfc1123 100644
--- a/pkgs/development/libraries/qtfeedback/default.nix
+++ b/pkgs/development/libraries/qtfeedback/default.nix
@@ -9,7 +9,7 @@
 
 mkDerivation {
   pname = "qtfeedback";
-  version = "unstable-2018-09-03";
+  version = "5.0.0-beta1-unstable-2018-03-29";
 
   outputs = [
     "out"

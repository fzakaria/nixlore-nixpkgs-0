From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] erlang_27: 27.3.4.5 -> 27.3.4.6
Date: Mon, 15 Dec 2025 16:15:04 +0000
Message-ID: <471065.patch.d5a32d4cbc2d@nixpkgs.nixlore.dev>
In-Reply-To: <471065@nixpkgs.nixlore.dev>
References: <471065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471065/commits/d5a32d4cbc2dcd1d403a40d0613d9da56b41d62e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-27.3.4.6
(cherry picked from commit e500d28dd285a03efb62cc4e1b9bc646e11e1ff9)
---
 pkgs/development/interpreters/erlang/27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/27.nix b/pkgs/development/interpreters/erlang/27.nix
index d74a1e9b751b..5528adfc1b33 100644
--- a/pkgs/development/interpreters/erlang/27.nix
+++ b/pkgs/development/interpreters/erlang/27.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "27.3.4.5";
-  sha256 = "sha256-6kFixIy74ACvNBhPWoUQDCH6N2KJ++5xAEqPQ9jvJ8o=";
+  version = "27.3.4.6";
+  sha256 = "sha256-QC8C7rOpRXFriZtmVc48Se7IQ61p4DSAXVobnDeEkAE=";
 }

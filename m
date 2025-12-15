From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] erlang_27: 27.3.4.4 -> 27.3.4.5
Date: Mon, 15 Dec 2025 16:15:03 +0000
Message-ID: <471065.patch.bc32bda87920@nixpkgs.nixlore.dev>
In-Reply-To: <471065@nixpkgs.nixlore.dev>
References: <471065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471065/commits/bc32bda87920c58d7f5d65cf61416c30769eca4b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-27.3.4.5
(cherry picked from commit 841fb3a98c55ce90cab95852daa2d03816ee256b)
---
 pkgs/development/interpreters/erlang/27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/27.nix b/pkgs/development/interpreters/erlang/27.nix
index abb31418952d..d74a1e9b751b 100644
--- a/pkgs/development/interpreters/erlang/27.nix
+++ b/pkgs/development/interpreters/erlang/27.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "27.3.4.4";
-  sha256 = "sha256-iHpEYXzaso1ZK9XLrT04t+BoX2Y6nSbT9rNjY1JoHPM=";
+  version = "27.3.4.5";
+  sha256 = "sha256-6kFixIy74ACvNBhPWoUQDCH6N2KJ++5xAEqPQ9jvJ8o=";
 }

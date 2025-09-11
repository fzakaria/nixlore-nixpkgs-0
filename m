From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] erlang_27: 27.3.4.2 -> 27.3.4.3
Date: Thu, 11 Sep 2025 14:10:49 +0000
Message-ID: <442046.patch.a2ea4cf7ecd8@nixpkgs.nixlore.dev>
In-Reply-To: <442046@nixpkgs.nixlore.dev>
References: <442046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442046/commits/a2ea4cf7ecd8924b2bc44a3a377cc1458347b998
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/erlang/otp/releases/tag/OTP-27.3.4.3
(cherry picked from commit 586cfaf842c9cf24969b7fbf77425c861f1957ec)
---
 pkgs/development/interpreters/erlang/27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/27.nix b/pkgs/development/interpreters/erlang/27.nix
index bc6b0507aac8..ee6baf22b471 100644
--- a/pkgs/development/interpreters/erlang/27.nix
+++ b/pkgs/development/interpreters/erlang/27.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "27.3.4.2";
-  sha256 = "sha256-wbaRSTwTrNADbShNHoWorWyD+2ul6NZbRs6isP3g+OI=";
+  version = "27.3.4.3";
+  sha256 = "sha256-p4M1PPrbpNq6la4kgTTCOa2f5/oYxNwMaSi59mhlM4o=";
 }

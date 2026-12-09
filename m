From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] beam29Packages.erlang: 29.1.3 -> 29.2
Date: Wed, 09 Dec 2026 21:53:35 +0000
Message-ID: <600039.patch.f02feec3c6e8@nixpkgs.nixlore.dev>
In-Reply-To: <600039@nixpkgs.nixlore.dev>
References: <600039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600039/commits/f02feec3c6e8776a96cf5113d846439c08412e8a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/erlang/otp/compare/OTP-29.1.3...OTP-29.2

Changelog: https://github.com/erlang/otp/releases/tag/OTP-29.2
(cherry picked from commit f67dfe758f9d7271d3f7b4ee0e03ceaf283dc508)
---
 pkgs/development/interpreters/erlang/29.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/29.nix b/pkgs/development/interpreters/erlang/29.nix
index 26d5bb392b1c..47c3175814cf 100644
--- a/pkgs/development/interpreters/erlang/29.nix
+++ b/pkgs/development/interpreters/erlang/29.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "29.1.3";
-  hash = "sha256-4iE84PlRkdVoZVNBOmGc+/kNINGipY4TEyGqJ4PiIFc=";
+  version = "29.2";
+  hash = "sha256-OPnaTEYUxTP4wDJDFckecc0+EzMx9HckCScwomOhNg4=";
 }

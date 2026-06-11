From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] beam27Packages.erlang: 27.3.4.11 -> 27.3.4.12
Date: Thu, 11 Jun 2026 03:15:25 +0000
Message-ID: <530582.patch.c34f8cb386ab@nixpkgs.nixlore.dev>
In-Reply-To: <530582@nixpkgs.nixlore.dev>
References: <530582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530582/commits/c34f8cb386abf63a1142a6c4d004952ad0cf144a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-27.3.4.12
(cherry picked from commit 69dd41b69e6e0382ce8c5ea30426e30a32f0772a)
---
 pkgs/development/interpreters/erlang/27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/27.nix b/pkgs/development/interpreters/erlang/27.nix
index 9614575f2620..52b3e41cee8a 100644
--- a/pkgs/development/interpreters/erlang/27.nix
+++ b/pkgs/development/interpreters/erlang/27.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "27.3.4.11";
-  hash = "sha256-yOgsaeUv6GwFX6qPVb28zet6Hli5vg/PZCKW2s2/JEA=";
+  version = "27.3.4.12";
+  hash = "sha256-RnCBGuqEEJ+3kkbiVNLSb8sAh2i9SNyH9ixkqtAbjsk=";
 }

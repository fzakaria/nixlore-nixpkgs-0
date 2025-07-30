From: "Dominic" <email@dwrege.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] documentation: how to update librewolf-unwrapped
Date: Wed, 30 Jul 2025 07:25:45 +0000
Message-ID: <429547.patch.b928e7fb85de@nixpkgs.nixlore.dev>
In-Reply-To: <429547@nixpkgs.nixlore.dev>
References: <429547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429547/commits/b928e7fb85decd190c59b628a94e01ffa0156a36
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 99a3bc9ce8334f69514b576bbb520d22a81fab3b)
---
 pkgs/applications/networking/browsers/librewolf/update.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/librewolf/update.nix b/pkgs/applications/networking/browsers/librewolf/update.nix
index f55e57abb065..9c210b211932 100644
--- a/pkgs/applications/networking/browsers/librewolf/update.nix
+++ b/pkgs/applications/networking/browsers/librewolf/update.nix
@@ -1,3 +1,5 @@
+# how to use
+# nix-update -u librewolf-unwrapped
 {
   writeScript,
   lib,

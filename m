From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] airshipper: remove unused input
Date: Mon, 26 Oct 2026 17:41:56 +0000
Message-ID: <579312.patch.11155005760c@nixpkgs.nixlore.dev>
In-Reply-To: <579312@nixpkgs.nixlore.dev>
References: <579312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579312/commits/11155005760c1d8a5fc5daff8f694130beb61b30
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit edb362d56f2e1293c594650f8427c4564505fcf5)
---
 pkgs/by-name/ai/airshipper/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ai/airshipper/package.nix b/pkgs/by-name/ai/airshipper/package.nix
index f698fa4c45fe..e8d7864d54c8 100644
--- a/pkgs/by-name/ai/airshipper/package.nix
+++ b/pkgs/by-name/ai/airshipper/package.nix
@@ -16,7 +16,6 @@
   alsa-lib,
   stdenv,
   libxcb,
-  cmake,
   pkg-config,
   makeWrapper,
   writeShellScript,

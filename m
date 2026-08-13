From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] airshipper: remove unused input
Date: Thu, 13 Aug 2026 13:24:35 +0000
Message-ID: <552298.patch.edb362d56f2e@nixpkgs.nixlore.dev>
In-Reply-To: <552298@nixpkgs.nixlore.dev>
References: <552298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552298/commits/edb362d56f2e1293c594650f8427c4564505fcf5
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

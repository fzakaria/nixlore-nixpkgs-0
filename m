From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slurm: remove unused fetchpatch argument
Date: Mon, 06 Apr 2026 07:21:59 +0000
Message-ID: <507196.patch.422dd5f21f27@nixpkgs.nixlore.dev>
In-Reply-To: <507196@nixpkgs.nixlore.dev>
References: <507196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507196/commits/422dd5f21f27fae1dadcfe32f6955241bebcc02b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slurm/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sl/slurm/package.nix b/pkgs/by-name/sl/slurm/package.nix
index 86121e3d22aa..0994c3675546 100644
--- a/pkgs/by-name/sl/slurm/package.nix
+++ b/pkgs/by-name/sl/slurm/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   runCommand,
   config,
   pkg-config,

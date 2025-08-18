From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux: remove unused argument
Date: Mon, 18 Aug 2025 02:04:48 +0000
Message-ID: <434608.patch.294574264e32@nixpkgs.nixlore.dev>
In-Reply-To: <434608@nixpkgs.nixlore.dev>
References: <434608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434608/commits/294574264e32d3129e178703912a2c8d5e0fcfe3
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/manual-config.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 9ec9720863ec..4456a3e0d5c6 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   buildPackages,
-  runCommand,
   bc,
   bison,
   flex,

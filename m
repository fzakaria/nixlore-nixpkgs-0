From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] dftd4: switch default buildType to meson
Date: Tue, 16 Jun 2026 19:26:22 +0000
Message-ID: <532430.patch.f35c16adc9a6@nixpkgs.nixlore.dev>
In-Reply-To: <532430@nixpkgs.nixlore.dev>
References: <532430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532430/commits/f35c16adc9a6ae2ac7b0afbf0c32447b7c306d63
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/df/dftd4/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/df/dftd4/package.nix b/pkgs/by-name/df/dftd4/package.nix
index e5a535443865..0b2c5944035c 100644
--- a/pkgs/by-name/df/dftd4/package.nix
+++ b/pkgs/by-name/df/dftd4/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   gfortran,
-  buildType ? "cmake",
+  buildType ? "meson",
   cmake,
   meson,
   ninja,

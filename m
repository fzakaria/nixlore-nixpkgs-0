From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quickjs: mark vulnerable for CVE-2026-3979
Date: Sat, 28 Mar 2026 21:03:29 +0000
Message-ID: <504494.patch.3c7969eb1844@nixpkgs.nixlore.dev>
In-Reply-To: <504494@nixpkgs.nixlore.dev>
References: <504494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504494/commits/3c7969eb18448e75435bf35eb27642d037329520
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 97b4afb818b6e60a523b4e7b2da82893ede32c6f)
---
 pkgs/by-name/qu/quickjs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qu/quickjs/package.nix b/pkgs/by-name/qu/quickjs/package.nix
index af4dc215a69e..3031919acfc3 100644
--- a/pkgs/by-name/qu/quickjs/package.nix
+++ b/pkgs/by-name/qu/quickjs/package.nix
@@ -127,6 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     knownVulnerabilities = [
       "CVE-2026-1144"
       "CVE-2026-1145"
+      "CVE-2026-3979"
     ];
   };
 })

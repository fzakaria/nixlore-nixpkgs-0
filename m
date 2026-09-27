From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chromaprint: removed unused package function argument
Date: Sun, 27 Sep 2026 14:46:33 +0000
Message-ID: <567525.patch.b3325227be8f@nixpkgs.nixlore.dev>
In-Reply-To: <567525@nixpkgs.nixlore.dev>
References: <567525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567525/commits/b3325227be8f3772470e3b7a275f6741bf56ffe4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromaprint/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
index f08c1c0e914e..9fb2cf6040cc 100644
--- a/pkgs/by-name/ch/chromaprint/package.nix
+++ b/pkgs/by-name/ch/chromaprint/package.nix
@@ -10,7 +10,6 @@
   testers,
   validatePkgConfig,
   nix-update-script,
-  withExamples ? true,
   withTools ? true,
 }:
 

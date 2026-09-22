From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quark-goldleaf: 1.2.0 -> 1.2.1
Date: Tue, 22 Sep 2026 19:18:15 +0000
Message-ID: <565980.patch.b0932c61c325@nixpkgs.nixlore.dev>
In-Reply-To: <565980@nixpkgs.nixlore.dev>
References: <565980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565980/commits/b0932c61c325722c059a73354151fb52a746eae4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quark-goldleaf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quark-goldleaf/package.nix b/pkgs/by-name/qu/quark-goldleaf/package.nix
index e523a7f68a4b..84a0795f1a2c 100644
--- a/pkgs/by-name/qu/quark-goldleaf/package.nix
+++ b/pkgs/by-name/qu/quark-goldleaf/package.nix
@@ -16,13 +16,13 @@ let
 in
 maven.buildMavenPackage rec {
   pname = "quark-goldleaf";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "XorTroll";
     repo = "Goldleaf";
     tag = version;
-    hash = "sha256-ldGNtNmn7ln53JvxRkP1AMPslKH0JtSPhBkyqytSx20=";
+    hash = "sha256-y150HMm3brW/nkETj2RrfQCRQK6kNsLv3nYKHncyzOM=";
   };
 
   sourceRoot = "${src.name}/Quark";

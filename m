From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mangojuice: modernize
Date: Mon, 21 Sep 2026 13:23:21 +0000
Message-ID: <565548.patch.8753c0080b83@nixpkgs.nixlore.dev>
In-Reply-To: <565548@nixpkgs.nixlore.dev>
References: <565548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565548/commits/8753c0080b833586924987d47b6cc6b9132df41d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangojuice/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/mangojuice/package.nix b/pkgs/by-name/ma/mangojuice/package.nix
index 4590b121c073..d68abe551876 100644
--- a/pkgs/by-name/ma/mangojuice/package.nix
+++ b/pkgs/by-name/ma/mangojuice/package.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgee
   ];
 
+  __structuredAttrs = true;
   strictDeps = true;
   dontWrapGApps = true;
 
@@ -87,5 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
       pluiedev
       getchoo
     ];
+    mainProgram = "mangojuice";
   };
 })

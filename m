From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astal.source: 0-unstable-2025-11-07 -> 0-unstable-2025-11-26
Date: Sun, 30 Nov 2025 11:00:36 +0000
Message-ID: <466534.patch.0b814f91b97d@nixpkgs.nixlore.dev>
In-Reply-To: <466534@nixpkgs.nixlore.dev>
References: <466534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466534/commits/0b814f91b97d9745b2a0f206b813eed6c0955dd8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/source.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/astal/source.nix b/pkgs/development/libraries/astal/source.nix
index 86295e01a649..c3d56406f597 100644
--- a/pkgs/development/libraries/astal/source.nix
+++ b/pkgs/development/libraries/astal/source.nix
@@ -7,15 +7,15 @@ let
   originalDrv = fetchFromGitHub {
     owner = "Aylur";
     repo = "astal";
-    rev = "5baeb660214bcafc9ae0b733a1bc84f5fa6078f4";
-    hash = "sha256-d5zsOdWeHZFP5Pc/QkgsX3UKkVDmcwY8nSJJJszMwVM=";
+    rev = "7d1fac8a4b2a14954843a978d2ddde86168c75ef";
+    hash = "sha256-Jh4VtPcK2Ov+RTcV9FtyQRsxiJmXFQGfqX6jjM7/mgc=";
   };
 in
 originalDrv.overrideAttrs (
   final: prev: {
     name = "${final.pname}-${final.version}"; # fetchFromGitHub already defines name
     pname = "astal-source";
-    version = "0-unstable-2025-11-07";
+    version = "0-unstable-2025-11-26";
 
     meta = prev.meta // {
       description = "Building blocks for creating custom desktop shells (source)";

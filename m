From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astal.source: 0-unstable-2025-11-03 -> 0-unstable-2025-11-07
Date: Mon, 10 Nov 2025 21:05:40 +0000
Message-ID: <460475.patch.e02f2cedcbca@nixpkgs.nixlore.dev>
In-Reply-To: <460475@nixpkgs.nixlore.dev>
References: <460475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460475/commits/e02f2cedcbcaca65a4abcb2e47f22c51697d45a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/source.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/astal/source.nix b/pkgs/development/libraries/astal/source.nix
index 06800f8c8038..86295e01a649 100644
--- a/pkgs/development/libraries/astal/source.nix
+++ b/pkgs/development/libraries/astal/source.nix
@@ -7,15 +7,15 @@ let
   originalDrv = fetchFromGitHub {
     owner = "Aylur";
     repo = "astal";
-    rev = "6976faba892be4c79d2b8b42710203b319278d7f";
-    hash = "sha256-aPoaaiZ8VCJhmeeuxrkrfNEWk9Ued7qPYjZFpmnRT3k=";
+    rev = "5baeb660214bcafc9ae0b733a1bc84f5fa6078f4";
+    hash = "sha256-d5zsOdWeHZFP5Pc/QkgsX3UKkVDmcwY8nSJJJszMwVM=";
   };
 in
 originalDrv.overrideAttrs (
   final: prev: {
     name = "${final.pname}-${final.version}"; # fetchFromGitHub already defines name
     pname = "astal-source";
-    version = "0-unstable-2025-11-03";
+    version = "0-unstable-2025-11-07";
 
     meta = prev.meta // {
       description = "Building blocks for creating custom desktop shells (source)";

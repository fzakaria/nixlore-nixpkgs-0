From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astal.source: 0-unstable-2025-10-23 -> 0-unstable-2025-11-03
Date: Tue, 04 Nov 2025 04:20:26 +0000
Message-ID: <458340.patch.0239ba3d7379@nixpkgs.nixlore.dev>
In-Reply-To: <458340@nixpkgs.nixlore.dev>
References: <458340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458340/commits/0239ba3d7379f841718efb2dd87e575359614545
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/source.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/astal/source.nix b/pkgs/development/libraries/astal/source.nix
index 3a962db76812..06800f8c8038 100644
--- a/pkgs/development/libraries/astal/source.nix
+++ b/pkgs/development/libraries/astal/source.nix
@@ -7,15 +7,15 @@ let
   originalDrv = fetchFromGitHub {
     owner = "Aylur";
     repo = "astal";
-    rev = "189bf73016c26d7d32729a913d6436cd7b1a0885";
-    hash = "sha256-U2r3/DKgr9Fq1yqWLCbKMSqRf8a1JctD0kj/ftBClsg=";
+    rev = "6976faba892be4c79d2b8b42710203b319278d7f";
+    hash = "sha256-aPoaaiZ8VCJhmeeuxrkrfNEWk9Ued7qPYjZFpmnRT3k=";
   };
 in
 originalDrv.overrideAttrs (
   final: prev: {
     name = "${final.pname}-${final.version}"; # fetchFromGitHub already defines name
     pname = "astal-source";
-    version = "0-unstable-2025-10-23";
+    version = "0-unstable-2025-11-03";
 
     meta = prev.meta // {
       description = "Building blocks for creating custom desktop shells (source)";

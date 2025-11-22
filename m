From: "Alexis Destrez" <krostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gci: fix go 1.25 build error by explicitly using buildGo124Module
Date: Sat, 22 Nov 2025 17:50:33 +0000
Message-ID: <464054.patch.72e615fcee5d@nixpkgs.nixlore.dev>
In-Reply-To: <464054@nixpkgs.nixlore.dev>
References: <464054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464054/commits/72e615fcee5d0740f18e8c6f768af636b76d7147
X-GitHub-Login: krostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gci/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gci/package.nix b/pkgs/by-name/gc/gci/package.nix
index 0230c320c73a..85df3c8ce586 100644
--- a/pkgs/by-name/gc/gci/package.nix
+++ b/pkgs/by-name/gc/gci/package.nix
@@ -1,9 +1,9 @@
 {
   lib,
-  buildGoModule,
+  buildGo124Module,
   fetchFromGitHub,
 }:
-buildGoModule rec {
+buildGo124Module rec {
   pname = "gci";
   version = "0.13.7";
 

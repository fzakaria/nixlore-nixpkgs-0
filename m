From: "Varun Narravula" <varun@snare.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fosrl-pangolin: add water-sucks to maintainers
Date: Tue, 23 Dec 2025 22:32:32 +0000
Message-ID: <473693.patch.93a73d3f4dc4@nixpkgs.nixlore.dev>
In-Reply-To: <473693@nixpkgs.nixlore.dev>
References: <473693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473693/commits/93a73d3f4dc4bc6cec1e61ce4689f97ed251ef81
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pangolin.nix | 1 +
 nixos/tests/pangolin.nix                       | 1 +
 pkgs/by-name/fo/fosrl-pangolin/package.nix     | 1 +
 3 files changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index fa2ca634138b..8f5b78ec7e11 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -555,5 +555,6 @@ in
   meta.maintainers = with lib.maintainers; [
     jackr
     sigmasquadron
+    water-sucks
   ];
 }
diff --git a/nixos/tests/pangolin.nix b/nixos/tests/pangolin.nix
index 696f3626cd4e..dc69f8116ae1 100644
--- a/nixos/tests/pangolin.nix
+++ b/nixos/tests/pangolin.nix
@@ -16,6 +16,7 @@ in
   meta.maintainers = with lib.maintainers; [
     jackr
     sigmasquadron
+    water-sucks
   ];
 
   # The full test is not yet implemented, but once upstream supports a way to
diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index 818f44b685f8..0d9a1aaad83a 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -168,6 +168,7 @@ buildNpmPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       jackr
       sigmasquadron
+      water-sucks
     ];
     platforms = lib.platforms.linux;
     mainProgram = "pangolin";

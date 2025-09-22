From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlroots: 0.19.0 -> 0.19.1
Date: Mon, 22 Sep 2025 19:57:15 +0000
Message-ID: <445317.patch.f716636267e5@nixpkgs.nixlore.dev>
In-Reply-To: <445317@nixpkgs.nixlore.dev>
References: <445317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445317/commits/f716636267e59f6da693a2f26ab34607274d2fa6
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chganges: https://gitlab.freedesktop.org/wlroots/wlroots/-/tags/0.19.1
---
 pkgs/development/libraries/wlroots/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 6cd9e74402ac..2fb4711bdcdf 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -169,8 +169,8 @@ rec {
   };
 
   wlroots_0_19 = generic {
-    version = "0.19.0";
-    hash = "sha256-I8z50yA/ukvXEC5TksG84+GrQpfC4drBJDRGw0R8RLk=";
+    version = "0.19.1";
+    hash = "sha256-Q4x6obwzYYncgoUzqFVzn/scjxsiUeAIlEWY43emdvA=";
     extraBuildInputs = [
       lcms2
     ];

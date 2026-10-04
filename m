From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.oci8: 3.4.0 -> 3.4.1
Date: Sun, 04 Oct 2026 20:43:45 +0000
Message-ID: <570277.patch.fa25b4a7db9a@nixpkgs.nixlore.dev>
In-Reply-To: <570277@nixpkgs.nixlore.dev>
References: <570277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570277/commits/fa25b4a7db9a8dd97b337ec0efb1b5aca6f3cf88
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/oci8/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/oci8/default.nix b/pkgs/development/php-packages/oci8/default.nix
index 9fe4dc9e7809..6c749443822d 100644
--- a/pkgs/development/php-packages/oci8/default.nix
+++ b/pkgs/development/php-packages/oci8/default.nix
@@ -19,8 +19,8 @@ let
       }
     else
       {
-        version = "3.4.0";
-        sha256 = "sha256-YPXDijyQxGHZbWHFEpx4xTq3hCJU3ANVIi5t0OqMEag=";
+        version = "3.4.1";
+        sha256 = "sha256-xtYSvHUNVR38FblpNG9qZxZ/REHwiUOtqj5/2l2Q3Ss=";
       };
 in
 buildPecl {

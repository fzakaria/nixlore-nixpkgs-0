From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssl: adapt version policy comments to current state
Date: Sun, 25 Oct 2026 19:28:07 +0000
Message-ID: <578952.patch.d0962611d776@nixpkgs.nixlore.dev>
In-Reply-To: <578952@nixpkgs.nixlore.dev>
References: <578952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578952/commits/d0962611d776c5c14e3f5ee1d4115a31e88e1fe1
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 20b4cabcf833..6fa3912ed099 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -405,8 +405,8 @@ let
 in
 {
   # intended version "policy":
-  # - latest 3.x LTS
-  # - latest 3.x non-LTS as preview/for development
+  # - latest LTS
+  # - latest non-LTS as preview/for development
   #
   # - other versions in between only when reasonable need is stated for some package
   # - backport every security critical fix release e.g. 3.0.y -> 3.0.y+1 but no new version, e.g. 3.1 -> 3.2

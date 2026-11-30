From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cargo-pgrx: 0.19.4 -> 0.20.1
Date: Mon, 30 Nov 2026 10:06:03 +0000
Message-ID: <595493.patch.408f22f244dc@nixpkgs.nixlore.dev>
In-Reply-To: <595493@nixpkgs.nixlore.dev>
References: <595493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595493/commits/408f22f244dc1dd5441052ab2cbfbc927de6c63a
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/development/tools/rust/cargo-pgrx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
index 68c260cb6fc3..1fb7ff7a8027 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/default.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/default.nix
@@ -81,9 +81,9 @@ in
   # Not to be used with buildPgrxExtension, where it should be pinned.
   # When you make an extension use the latest version, *copy* this to a separate pinned attribute.
   cargo-pgrx = generic {
-    version = "0.19.4";
-    hash = "sha256-ePwf0BrzjZGlYda8OBIZ15QBTtbDEu7I69lF/llA1v4=";
-    cargoHash = "sha256-ZUxcx6AXzv5IahiKl3YfqPh9A9PL/QbL6qcGBdp/hNc=";
+    version = "0.20.1";
+    hash = "sha256-VH1tfvWr54Bp4VGsyjuEdfE1TW0tgvhCCQiDTH2dQ2A=";
+    cargoHash = "sha256-SVOezOIQwhr9otRQ6vFZaMw0Dywjc8XccmUrIjXj6/I=";
   };
 }
 // lib.mapAttrs (_: generic) (import ./pinned.nix)

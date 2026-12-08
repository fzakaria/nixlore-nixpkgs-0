From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-kiosk: 1.0.13 -> 1.0.14
Date: Tue, 08 Dec 2026 19:08:35 +0000
Message-ID: <599537.patch.d446a942150d@nixpkgs.nixlore.dev>
In-Reply-To: <599537@nixpkgs.nixlore.dev>
References: <599537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599537/commits/d446a942150db41a7820b6f32d4b5c80f77a3cb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-kiosk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-kiosk/package.nix b/pkgs/by-name/gr/grafana-kiosk/package.nix
index 02d80c8084a7..1ed530a8c900 100644
--- a/pkgs/by-name/gr/grafana-kiosk/package.nix
+++ b/pkgs/by-name/gr/grafana-kiosk/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana-kiosk";
-  version = "1.0.13";
+  version = "1.0.14";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "grafana-kiosk";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6dW3uzFnNKKgvjZLweMQYkOXn7nEVFwos9CcZnv1Eso=";
+    hash = "sha256-js8LNA1hHOgY+oLOT/AV/I6gSQLfFKbglMzOhnqiDlk=";
   };
 
-  vendorHash = "sha256-EFk/0KFopbnRGxeY9e6Zqf3nAyoX0SZijkUsSN8nw78=";
+  vendorHash = "sha256-8tIKigg2dxdu7oVSadEb/uUK2MPgLGQwqmqVrq0O338=";
 
   nativeBuildInputs = [ makeWrapper ];
   postFixup = ''

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-kiosk: 1.0.12 -> 1.0.13
Date: Tue, 17 Nov 2026 09:19:21 +0000
Message-ID: <589416.patch.a326e6e8537c@nixpkgs.nixlore.dev>
In-Reply-To: <589416@nixpkgs.nixlore.dev>
References: <589416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589416/commits/a326e6e8537c14b0fbaf25c5ea26c5766aab1151
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-kiosk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-kiosk/package.nix b/pkgs/by-name/gr/grafana-kiosk/package.nix
index eecb75819a60..02d80c8084a7 100644
--- a/pkgs/by-name/gr/grafana-kiosk/package.nix
+++ b/pkgs/by-name/gr/grafana-kiosk/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana-kiosk";
-  version = "1.0.12";
+  version = "1.0.13";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "grafana-kiosk";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NfLS7N1J71HnDx3oTfWf3lsWp3XNx18Jk7qwNPMfOZA=";
+    hash = "sha256-6dW3uzFnNKKgvjZLweMQYkOXn7nEVFwos9CcZnv1Eso=";
   };
 
-  vendorHash = "sha256-Czxxuy4ptsUx9cqog6wsHkUzS+j7WGj8PGsa4MDRJEE=";
+  vendorHash = "sha256-EFk/0KFopbnRGxeY9e6Zqf3nAyoX0SZijkUsSN8nw78=";
 
   nativeBuildInputs = [ makeWrapper ];
   postFixup = ''

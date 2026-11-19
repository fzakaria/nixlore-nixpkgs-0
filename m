From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-pihole-exporter: 1.3.1 -> 1.4.0
Date: Thu, 19 Nov 2026 20:35:41 +0000
Message-ID: <590585.patch.dbfdd2e0d427@nixpkgs.nixlore.dev>
In-Reply-To: <590585@nixpkgs.nixlore.dev>
References: <590585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590585/commits/dbfdd2e0d4276a58109dbf228b61d5134e6ef485
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-pihole-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-pihole-exporter/package.nix b/pkgs/by-name/pr/prometheus-pihole-exporter/package.nix
index 7b4876d306cf..387f3b8987c8 100644
--- a/pkgs/by-name/pr/prometheus-pihole-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-pihole-exporter/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "pihole-exporter";
-  version = "1.3.1";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "eko";
     repo = "pihole-exporter";
     rev = "v${version}";
-    sha256 = "sha256-y/ACJ85gy3HnqZ/KZM4OvjdXv1CeYesJvzGCCZlgpQk=";
+    sha256 = "sha256-lKBYOPZOriLQql9iOXJa1BvHNu1Bt60/F6BoHUxdoHs=";
   };
 
   vendorHash = "sha256-qAcxX4yIyd/fWsJ4CM0QEn+f7JAeY1LgUr3aGE+SAPM=";

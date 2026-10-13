From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kuma-experimental: 2.14.5 -> 3.0.1
Date: Tue, 13 Oct 2026 20:20:51 +0000
Message-ID: <573751.patch.bf0c4b1e0415@nixpkgs.nixlore.dev>
In-Reply-To: <573751@nixpkgs.nixlore.dev>
References: <573751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573751/commits/bf0c4b1e04152b8280d2942f5e5669d322e1a090
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuma/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kuma/package.nix b/pkgs/by-name/ku/kuma/package.nix
index 7ded7a09d89d..b3f634f1e4ee 100644
--- a/pkgs/by-name/ku/kuma/package.nix
+++ b/pkgs/by-name/ku/kuma/package.nix
@@ -17,17 +17,17 @@
 
 buildGo127Module rec {
   inherit pname;
-  version = "2.14.5";
+  version = "3.0.1";
   tags = lib.optionals enableGateway [ "gateway" ];
 
   src = fetchFromGitHub {
     owner = "kumahq";
     repo = "kuma";
     tag = "v${version}";
-    hash = "sha256-vMoCH/lGqJBmzDzAc0S5K/ubxeiWC1PVlQ0q2XLO5FA=";
+    hash = "sha256-tZGmywuMWBK1LgOmhDalhrBEcd16QpgvM12bzDhtqek=";
   };
 
-  vendorHash = "sha256-RdJ1eLlYSaKrbVguAWu/tXjExIbNlBWKjSKfheegxsk=";
+  vendorHash = "sha256-RH9ZYy3NVyX7gl7Cyj6K9UuQ1hkebcqL8MnZqMCM1Jw=";
 
   # no test files
   doCheck = false;

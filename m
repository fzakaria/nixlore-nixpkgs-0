From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nextcloud-exporter: 0.9.1 -> 0.9.2
Date: Sun, 18 Oct 2026 19:24:05 +0000
Message-ID: <575720.patch.e4504f988cdb@nixpkgs.nixlore.dev>
In-Reply-To: <575720@nixpkgs.nixlore.dev>
References: <575720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575720/commits/e4504f988cdb70d9c3f991f7001971a25bf2d04d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix b/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix
index 28dfa1604780..96fddc3cd7f4 100644
--- a/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "prometheus-nextcloud-exporter";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "xperimental";
     repo = "nextcloud-exporter";
     rev = "v${version}";
-    sha256 = "sha256-inUdo7LVx5EreYnw/5UKGu1frIeK2fHnNPAAXowRCn4=";
+    sha256 = "sha256-afIO6lo2eeAHMhz3VTsEvBUZYCVNenHdjG/YM/Dpz/A=";
   };
 
-  vendorHash = "sha256-3HrJ1HtovA/GJJw96eQQTRnwzMUE4E24lVHc8rhZqzY=";
+  vendorHash = "sha256-QfCB3t1J5fTcTV1h91I/82fWXvuqrH4F7ksvKvB9zrw=";
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) nextcloud; };
 

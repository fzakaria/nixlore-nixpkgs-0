From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nextcloud-exporter: 0.9.0 -> 0.9.1
Date: Tue, 07 Apr 2026 02:12:26 +0000
Message-ID: <507457.patch.1924908ed5e4@nixpkgs.nixlore.dev>
In-Reply-To: <507457@nixpkgs.nixlore.dev>
References: <507457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507457/commits/1924908ed5e4288bd2f373c5bd5d1b4f8bf8d876
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix b/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix
index 856a881ac8b1..28dfa1604780 100644
--- a/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-nextcloud-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "prometheus-nextcloud-exporter";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "xperimental";
     repo = "nextcloud-exporter";
     rev = "v${version}";
-    sha256 = "sha256-S8r9WXWKneik+r6gdwWdDOWXpNkqr9aVem76Jmdligg=";
+    sha256 = "sha256-inUdo7LVx5EreYnw/5UKGu1frIeK2fHnNPAAXowRCn4=";
   };
 
-  vendorHash = "sha256-isT/ntUnixB76WxnMm/5TUd9JeaCy7vkCwVtkc95o2M=";
+  vendorHash = "sha256-3HrJ1HtovA/GJJw96eQQTRnwzMUE4E24lVHc8rhZqzY=";
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) nextcloud; };
 

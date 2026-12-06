From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-blackbox-exporter: 0.29.1 -> 0.30.0
Date: Sun, 06 Dec 2026 14:19:21 +0000
Message-ID: <598323.patch.9250ed0242cf@nixpkgs.nixlore.dev>
In-Reply-To: <598323@nixpkgs.nixlore.dev>
References: <598323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598323/commits/9250ed0242cfe0044258bea0b422b6427282931d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix b/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
index 9ce1401a5885..a490079a4a98 100644
--- a/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-blackbox-exporter/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule rec {
   pname = "blackbox_exporter";
-  version = "0.29.1";
+  version = "0.30.0";
   rev = "v${version}";
 
   src = fetchFromGitHub {
     inherit rev;
     owner = "prometheus";
     repo = "blackbox_exporter";
-    sha256 = "sha256-LbS7lL6GLZuHDtYZspdeIJp/xuZb/RCHpVOyPpb43s4=";
+    sha256 = "sha256-csnbOoetuBWgG59wAHuEhEdOvUluPsMaNKABf0vlA3I=";
   };
 
-  vendorHash = "sha256-R0VbqZ13T+tpH9dRpMoYW7aRg08casYIZeNDdBZvoyc=";
+  vendorHash = "sha256-o1jii1wblOZqB6OW7ygsBGc8wy0QFzZv19wS4Sehgk0=";
 
   # dns-lookup is performed for the tests
   doCheck = false;

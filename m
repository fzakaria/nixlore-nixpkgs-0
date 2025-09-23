From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gosu: 1.18 -> 1.19
Date: Tue, 23 Sep 2025 20:27:03 +0000
Message-ID: <445635.patch.e77750920af0@nixpkgs.nixlore.dev>
In-Reply-To: <445635@nixpkgs.nixlore.dev>
References: <445635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445635/commits/e77750920af0e75dbfafbfbe108a246c2003fb32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gosu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gosu/package.nix b/pkgs/by-name/go/gosu/package.nix
index 6480671deefb..711833a86f50 100644
--- a/pkgs/by-name/go/gosu/package.nix
+++ b/pkgs/by-name/go/gosu/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "gosu";
-  version = "1.18";
+  version = "1.19";
 
   src = fetchFromGitHub {
     owner = "tianon";
     repo = "gosu";
     rev = version;
-    hash = "sha256-2zoP9B2JQLWMXc6Qrv6PD8+mGXvgDXNamAWaWRoJZMo=";
+    hash = "sha256-Kl7roHOoKVPhWX4TWXP65brxV+bVBOAyphmWVpAQ15E=";
   };
 
   vendorHash = "sha256-/Q9h3uwnna9YDqNv8+2VOMaCbvsf9r7CvPrWwv5DvLE=";

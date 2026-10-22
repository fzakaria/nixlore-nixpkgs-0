From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-bird-exporter: 1.7.0 -> 1.7.1
Date: Thu, 22 Oct 2026 08:54:42 +0000
Message-ID: <577250.patch.b1428d95dc16@nixpkgs.nixlore.dev>
In-Reply-To: <577250@nixpkgs.nixlore.dev>
References: <577250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577250/commits/b1428d95dc1638832b500e7718385c5d94c7951e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-bird-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-bird-exporter/package.nix b/pkgs/by-name/pr/prometheus-bird-exporter/package.nix
index 6d94ac82b3d8..37aac2bf4e1f 100644
--- a/pkgs/by-name/pr/prometheus-bird-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-bird-exporter/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "bird-exporter";
-  version = "1.7.0";
+  version = "1.7.1";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule (finalAttrs: {
     owner = "czerwonk";
     repo = "bird_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NidsYTeYdFr+chY+3h2G4JUE3v9BX9yiv/nlfK/lyKs=";
+    hash = "sha256-7JAQogb5L5DaNrz4oHbPRlPiostSbNZZP12YpyvMJ3A=";
   };
 
-  vendorHash = "sha256-nBZDxAUBYJMIXF3Yh9Br3PI38Gn8NuI+MEV+hQsvx6Q=";
+  vendorHash = "sha256-7LvXpLHaa1lXqULn4lDcPwg58Ue2RGFp7BM7ytQZPd8=";
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) bird; };
 

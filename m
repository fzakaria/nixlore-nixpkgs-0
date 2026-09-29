From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud35: 35.0.0 -> 35.0.1
Date: Tue, 29 Sep 2026 15:05:20 +0000
Message-ID: <568297.patch.ec2e8cd1ecf3@nixpkgs.nixlore.dev>
In-Reply-To: <568297@nixpkgs.nixlore.dev>
References: <568297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568297/commits/ec2e8cd1ecf383e44689be53ce4e433745c5effa
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index e4702c36a26b..4f17109cbf9c 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -69,8 +69,8 @@ in
   };
 
   nextcloud35 = generic {
-    version = "35.0.0";
-    hash = "sha256-2MFl52SnpN6C6z3sUQ1m4Z8tgiGFcmBK+cFdmamKKaA=";
+    version = "35.0.1";
+    hash = "sha256-ftMF6IAZLYBLqDF5oZ3SIldnlgjWMWGmEc4/ipGNKqY=";
     packages = nextcloud35Packages;
   };
 

From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud35: 35.0.0 -> 35.0.1
Date: Fri, 02 Oct 2026 18:22:06 +0000
Message-ID: <569536.patch.ea61ffc68421@nixpkgs.nixlore.dev>
In-Reply-To: <569536@nixpkgs.nixlore.dev>
References: <569536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569536/commits/ea61ffc68421c2a8954004a01035a4bc56a3fff0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ec2e8cd1ecf383e44689be53ce4e433745c5effa)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 0d9442c38a3e..dd04f229795a 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -77,8 +77,8 @@ in
   };
 
   nextcloud35 = generic {
-    version = "35.0.0";
-    hash = "sha256-2MFl52SnpN6C6z3sUQ1m4Z8tgiGFcmBK+cFdmamKKaA=";
+    version = "35.0.1";
+    hash = "sha256-ftMF6IAZLYBLqDF5oZ3SIldnlgjWMWGmEc4/ipGNKqY=";
     packages = nextcloud35Packages;
   };
 

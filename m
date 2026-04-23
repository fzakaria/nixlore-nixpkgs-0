From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livekit-ingress: 1.4.3 -> 1.5.0
Date: Thu, 23 Apr 2026 01:45:25 +0000
Message-ID: <512617.patch.551374ceb55d@nixpkgs.nixlore.dev>
In-Reply-To: <512617@nixpkgs.nixlore.dev>
References: <512617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512617/commits/551374ceb55d0d5cbb866996795f969575b0def5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit-ingress/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/livekit-ingress/package.nix b/pkgs/by-name/li/livekit-ingress/package.nix
index 72efa9ad229f..8d25c88b6d37 100644
--- a/pkgs/by-name/li/livekit-ingress/package.nix
+++ b/pkgs/by-name/li/livekit-ingress/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "livekit-ingress";
-  version = "1.4.3";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "livekit";
     repo = "ingress";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gt1oIAKEBwQWqDCLSsRgoe7oIk5jDNReN+dFYUNnRUc=";
+    hash = "sha256-Xg69NfsEWJEJcRcLBkMgBmCEIVhSe1wjxWxBbO1k1e0=";
   };
 
-  vendorHash = "sha256-fttI+xNzHiDWKGkl20oGJOcWffElmmqNd7gbb5FiQZc=";
+  vendorHash = "sha256-n8QT+wRCxFq9vcclsOnLjc0NG2NJTgo2ouqXedSdKvQ=";
 
   subPackages = [ "cmd/server" ];
 

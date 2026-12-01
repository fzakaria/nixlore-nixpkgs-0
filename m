From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnscontrol: 5.10.1 -> 5.11.0
Date: Tue, 01 Dec 2026 22:06:16 +0000
Message-ID: <596307.patch.366430bd7210@nixpkgs.nixlore.dev>
In-Reply-To: <596307@nixpkgs.nixlore.dev>
References: <596307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596307/commits/366430bd7210a6f1a13a6e48fe110563421ed179
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnscontrol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dn/dnscontrol/package.nix b/pkgs/by-name/dn/dnscontrol/package.nix
index 352a02391287..02eb00a6926e 100644
--- a/pkgs/by-name/dn/dnscontrol/package.nix
+++ b/pkgs/by-name/dn/dnscontrol/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dnscontrol";
-  version = "5.10.1";
+  version = "5.11.0";
 
   src = fetchFromGitHub {
     owner = "DNSControl";
     repo = "dnscontrol";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UeQUJTFku9geNTlSBc33mVvgiV6XsOPRXvHfBVctaXw=";
+    hash = "sha256-2FvctUaXQ2azbI316GHsdIcpoCNHqZ/6j8K2bqZluhY=";
   };
 
   vendorHash = "sha256-wY4FXdy8NHsz+og3VZcyWdD9KAm1/eULzTY0s1xg42w=";

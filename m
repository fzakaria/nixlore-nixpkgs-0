From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-mockery: 3.9.1 -> 3.9.2
Date: Tue, 24 Nov 2026 00:21:05 +0000
Message-ID: <592347.patch.5d7447369bfe@nixpkgs.nixlore.dev>
In-Reply-To: <592347@nixpkgs.nixlore.dev>
References: <592347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592347/commits/5d7447369bfe65537b8f6195ca84ece2d0088881
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-mockery/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-mockery/package.nix b/pkgs/by-name/go/go-mockery/package.nix
index 5d501a7b6d26..7cde4d3bcedc 100644
--- a/pkgs/by-name/go/go-mockery/package.nix
+++ b/pkgs/by-name/go/go-mockery/package.nix
@@ -12,13 +12,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "go-mockery";
-  version = "3.9.1";
+  version = "3.9.2";
 
   src = fetchFromGitHub {
     owner = "vektra";
     repo = "mockery";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ARxAe7e0UJWaOgYo65pPNB7a1m1n6CpTLk0I+g2Zfz4=";
+    hash = "sha256-8DZFCcu19KQRUTeq2RWafZjj6ObJd56lmajl+o6jpEo=";
   };
 
   proxyVendor = true;

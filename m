From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix-tlspol: 1.14.3 -> 1.14.4
Date: Wed, 21 Oct 2026 00:02:37 +0000
Message-ID: <576601.patch.dd3632d8cd7a@nixpkgs.nixlore.dev>
In-Reply-To: <576601@nixpkgs.nixlore.dev>
References: <576601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576601/commits/dd3632d8cd7ab9c37048c761b5c46e84088b39b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postfix-tlspol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postfix-tlspol/package.nix b/pkgs/by-name/po/postfix-tlspol/package.nix
index f532534336f4..6e0f9b4fd620 100644
--- a/pkgs/by-name/po/postfix-tlspol/package.nix
+++ b/pkgs/by-name/po/postfix-tlspol/package.nix
@@ -7,13 +7,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "postfix-tlspol";
-  version = "1.14.3";
+  version = "1.14.4";
 
   src = fetchFromGitHub {
     owner = "Zuplu";
     repo = "postfix-tlspol";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p/SwKNWuPthlqlYrYnAwJHBWMB087HYAsXC4f3p7M08=";
+    hash = "sha256-+z5dkhM/UTKadY81dozVkPTcE6gzrN+ygXNWnag5ANw=";
   };
 
   vendorHash = null;

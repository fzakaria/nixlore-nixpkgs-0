From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix-tlspol: 1.14.1 -> 1.14.3
Date: Sat, 10 Oct 2026 13:24:15 +0000
Message-ID: <572488.patch.4188c42914a2@nixpkgs.nixlore.dev>
In-Reply-To: <572488@nixpkgs.nixlore.dev>
References: <572488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572488/commits/4188c42914a202dd7757309513ca4cf49eb3362f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Zuplu/postfix-tlspol/releases/tag/v1.14.2
https://github.com/Zuplu/postfix-tlspol/releases/tag/v1.14.3
---
 pkgs/by-name/po/postfix-tlspol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postfix-tlspol/package.nix b/pkgs/by-name/po/postfix-tlspol/package.nix
index ee3e75bd9bf7..f532534336f4 100644
--- a/pkgs/by-name/po/postfix-tlspol/package.nix
+++ b/pkgs/by-name/po/postfix-tlspol/package.nix
@@ -7,13 +7,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "postfix-tlspol";
-  version = "1.14.1";
+  version = "1.14.3";
 
   src = fetchFromGitHub {
     owner = "Zuplu";
     repo = "postfix-tlspol";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6RriOFfFZ6Ad1lC3gvCY9LTJ5QrcohmSm1rE7xihkao=";
+    hash = "sha256-p/SwKNWuPthlqlYrYnAwJHBWMB087HYAsXC4f3p7M08=";
   };
 
   vendorHash = null;

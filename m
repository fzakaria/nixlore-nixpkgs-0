From: "Jonathan Roemer" <jroemer@cytracom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Release tags are not prepended with v
Date: Wed, 22 Oct 2025 19:25:18 +0000
Message-ID: <454651.patch.018f6e50577e@nixpkgs.nixlore.dev>
In-Reply-To: <454651@nixpkgs.nixlore.dev>
References: <454651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454651/commits/018f6e50577ec7058abbd72b0094a7816e94a3aa
X-GitHub-Login: pid1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/descope/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/descope/default.nix b/pkgs/development/python-modules/descope/default.nix
index 2edb73d97f35..80c13250abd2 100644
--- a/pkgs/development/python-modules/descope/default.nix
+++ b/pkgs/development/python-modules/descope/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Descope Python SDK";
     homepage = "https://descope.com/";
-    changelog = "https://github.com/descope/python-sdk/releases/tag/v${version}";
+    changelog = "https://github.com/descope/python-sdk/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ pid1 ];
   };

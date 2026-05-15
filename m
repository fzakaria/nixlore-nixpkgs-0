From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podofo_1_0: 1.0.3 -> 1.0.4, fix CVE-2026-44348
Date: Fri, 15 May 2026 22:52:05 +0000
Message-ID: <520646.patch.851f500f1630@nixpkgs.nixlore.dev>
In-Reply-To: <520646@nixpkgs.nixlore.dev>
References: <520646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520646/commits/851f500f163044651b89c11f0e548e320ece1fb1
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podofo_1_0/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podofo_1_0/package.nix b/pkgs/by-name/po/podofo_1_0/package.nix
index 09c2c3fc4950..b46cf71f41f5 100644
--- a/pkgs/by-name/po/podofo_1_0/package.nix
+++ b/pkgs/by-name/po/podofo_1_0/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "podofo";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "podofo";
     repo = "podofo";
     rev = finalAttrs.version;
-    hash = "sha256-BJSQkcaE3oKq7ojJgfPyvOphw7pq+ilEIVIxaoIcdXw=";
+    hash = "sha256-u2XCM7DQe8YtSeUXGxUlI7/1/PwrllgOG9A+6G99h20=";
   };
 
   outputs = [

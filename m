From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komari-agent: 1.5.11 -> 1.6.20
Date: Mon, 30 Nov 2026 21:16:13 +0000
Message-ID: <595800.patch.58b0416ab1b3@nixpkgs.nixlore.dev>
In-Reply-To: <595800@nixpkgs.nixlore.dev>
References: <595800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595800/commits/58b0416ab1b3855b1330eefd720b070f63925ef4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komari-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/komari-agent/package.nix b/pkgs/by-name/ko/komari-agent/package.nix
index c96cea2574fa..acf7b1252072 100644
--- a/pkgs/by-name/ko/komari-agent/package.nix
+++ b/pkgs/by-name/ko/komari-agent/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "komari-agent";
-  version = "1.5.11";
+  version = "1.6.20";
 
   src = fetchFromGitHub {
     owner = "komari-monitor";
     repo = "komari-agent";
     tag = finalAttrs.version;
-    hash = "sha256-1jemWrMcdJ4RIhcRyxmFahLQZ34Q1QSQLgO6BoHhOGw=";
+    hash = "sha256-MLTQZHB19o662xiYLoAEw5O11UaccwiFq5R4Hs1Tk7k=";
   };
 
-  vendorHash = "sha256-teKx9u7M2ZQdd7G3xSCqhwjcHRzBzKeBViSl62TRg+g=";
+  vendorHash = "sha256-Pj2uk9SrxfMrQ4NOztHFjBkrrQQa41WhX+XfNbEwzfQ=";
 
   ldflags = [
     "-s"

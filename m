From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etlegacy: set pname instead of name
Date: Fri, 23 Jan 2026 10:20:38 +0000
Message-ID: <483008.patch.02cf885f949f@nixpkgs.nixlore.dev>
In-Reply-To: <483008@nixpkgs.nixlore.dev>
References: <483008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483008/commits/02cf885f949f8975a4085e73c0ce0e7f82111772
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etlegacy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/etlegacy/package.nix b/pkgs/by-name/et/etlegacy/package.nix
index ac9927f3b810..250775ae043e 100644
--- a/pkgs/by-name/et/etlegacy/package.nix
+++ b/pkgs/by-name/et/etlegacy/package.nix
@@ -8,7 +8,7 @@
 }:
 
 symlinkJoin {
-  name = "etlegacy";
+  pname = "etlegacy";
   version = "2.83.2";
 
   paths = [

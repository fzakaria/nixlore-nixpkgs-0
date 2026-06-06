From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asccli: 1.5.4 -> 2.5.0
Date: Sat, 06 Jun 2026 06:24:33 +0000
Message-ID: <528672.patch.8891ecde90ed@nixpkgs.nixlore.dev>
In-Reply-To: <528672@nixpkgs.nixlore.dev>
References: <528672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528672/commits/8891ecde90edab6d10df0ffdbfc7913f23401f65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asccli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asccli/package.nix b/pkgs/by-name/as/asccli/package.nix
index 5cb8c42df1e9..26f3bddd1db5 100644
--- a/pkgs/by-name/as/asccli/package.nix
+++ b/pkgs/by-name/as/asccli/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "asccli";
-  version = "1.5.4";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "rorkai";
     repo = "App-Store-Connect-CLI";
     tag = "${finalAttrs.version}";
-    hash = "sha256-5mvIxq3tTQjwX7aOJwpeBSYPviKzYuK8/VDL6F1MQJs=";
+    hash = "sha256-eyY/6R0Dr2ZLjz4pnrN/orNroQKs04ZrWzPCPoM3IHU=";
   };
 
-  vendorHash = "sha256-XBEDMUGwSh8P+dVKMebN3zD83e1odAN+Wy15yys0+2M=";
+  vendorHash = "sha256-Vv3dx8BDteNe5yuNsI7QQALFhjF0N1tFO1w78beQ6qQ=";
 
   ldflags = [
     "-s"

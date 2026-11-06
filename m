From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfy-alertmanager: 1.0.1 -> 1.0.2
Date: Fri, 06 Nov 2026 04:26:06 +0000
Message-ID: <583862.patch.1b753b8ef1d6@nixpkgs.nixlore.dev>
In-Reply-To: <583862@nixpkgs.nixlore.dev>
References: <583862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583862/commits/1b753b8ef1d67e1e749519501a9556c6b5e31c41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntfy-alertmanager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nt/ntfy-alertmanager/package.nix b/pkgs/by-name/nt/ntfy-alertmanager/package.nix
index d9e10d8c2f30..508d127c02b3 100644
--- a/pkgs/by-name/nt/ntfy-alertmanager/package.nix
+++ b/pkgs/by-name/nt/ntfy-alertmanager/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "ntfy-alertmanager";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchurl {
     url = "https://git.xenrox.net/~xenrox/ntfy-alertmanager/refs/download/v${finalAttrs.version}/ntfy-alertmanager-${finalAttrs.version}.tar.gz";
-    hash = "sha256-L5WyJ+O45OKAwdhMGb+j/UQSz19nwdUx7bEzyRsN8j0=";
+    hash = "sha256-1xTk27oyEOeUY9T+4Lzk/tCLTs0QG2oPff+m3fGeG5o=";
   };
 
-  vendorHash = "sha256-0yMQXeKHKdlELTu8uIRqXzaW601LHNTqkl3MwxGq9u4=";
+  vendorHash = "sha256-PfC9gfoXiIMNCEZNKKufW5Ar0TQf66fVSS/iEXSTJfs=";
 
   meta = {
     description = "Bridge between ntfy and Alertmanager";

From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotop: enable structuredAttrs
Date: Tue, 27 Oct 2026 00:50:47 +0000
Message-ID: <579468.patch.02973101c89f@nixpkgs.nixlore.dev>
In-Reply-To: <579468@nixpkgs.nixlore.dev>
References: <579468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579468/commits/02973101c89f48f52e15ba5d4ced05ef152e7556
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/gotop/package.nix b/pkgs/by-name/go/gotop/package.nix
index ded71d3bf8d1..697f1e7e617b 100644
--- a/pkgs/by-name/go/gotop/package.nix
+++ b/pkgs/by-name/go/gotop/package.nix
@@ -10,6 +10,8 @@ buildGoModule (finalAttrs: {
   pname = "gotop";
   version = "4.2.0";
 
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "man"

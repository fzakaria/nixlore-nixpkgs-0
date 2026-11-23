From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] rqlite: enable structuredAttrs
Date: Mon, 23 Nov 2026 21:25:46 +0000
Message-ID: <592270.patch.0aa5ed9d4dc4@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/0aa5ed9d4dc47a79b4463dd1ef6f502bba997aaa
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/rq/rqlite/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rq/rqlite/package.nix b/pkgs/by-name/rq/rqlite/package.nix
index c4677cc8aaa2..4860e872503f 100644
--- a/pkgs/by-name/rq/rqlite/package.nix
+++ b/pkgs/by-name/rq/rqlite/package.nix
@@ -11,6 +11,8 @@ buildGo127Module (
     cmdPackage = "github.com/rqlite/rqlite/v${lib.versions.major finalAttrs.version}/cmd";
   in
   {
+    __structuredAttrs = true;
+
     pname = "rqlite";
     version = "10.7.3";
 

From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-manual: set pname and version
Date: Fri, 06 Feb 2026 16:01:11 +0000
Message-ID: <487669.patch.a49f17123649@nixpkgs.nixlore.dev>
In-Reply-To: <487669@nixpkgs.nixlore.dev>
References: <487669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487669/commits/a49f1712364908e23f8b5c121977fb47ad341096
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 74af2d68abe6..4ea169118542 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -54,7 +54,8 @@ stdenvNoCC.mkDerivation (
     };
   in
   {
-    name = "nixpkgs-manual";
+    inherit (lib.trivial) version;
+    pname = "nixpkgs-manual";
 
     nativeBuildInputs = [ nixos-render-docs ];
 

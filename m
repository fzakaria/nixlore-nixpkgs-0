From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdrift: set pname and version
Date: Mon, 09 Feb 2026 09:41:12 +0000
Message-ID: <488672.patch.5379a717144d@nixpkgs.nixlore.dev>
In-Reply-To: <488672@nixpkgs.nixlore.dev>
References: <488672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488672/commits/5379a717144d199feb0ef6b2aa611b7248a131a6
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vd/vdrift/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vd/vdrift/package.nix b/pkgs/by-name/vd/vdrift/package.nix
index fd067b02cf67..bb6c52ed3dca 100644
--- a/pkgs/by-name/vd/vdrift/package.nix
+++ b/pkgs/by-name/vd/vdrift/package.nix
@@ -86,6 +86,7 @@ in
   exec ${bin}/bin/vdrift "$@"
 '').overrideAttrs
   (_: {
+    inherit (bin) pname version;
     name = wrappedName;
     meta = bin.meta // {
       hydraPlatforms = [ ];

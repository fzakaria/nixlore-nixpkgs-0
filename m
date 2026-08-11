From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meson: enable strictDeps
Date: Tue, 11 Aug 2026 21:06:43 +0000
Message-ID: <551628.patch.94f632bd36a0@nixpkgs.nixlore.dev>
In-Reply-To: <551628@nixpkgs.nixlore.dev>
References: <551628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551628/commits/94f632bd36a04304c940582cb075474209a821c3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 5c96d1771693..4a62af8e8d51 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -106,6 +106,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     libblocksruntime
   ];
 
+  strictDeps = true;
+
   checkPhase = lib.concatStringsSep "\n" (
     [
       "runHook preCheck"

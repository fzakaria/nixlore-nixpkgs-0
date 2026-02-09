From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unicode-emoji: set pname and version
Date: Mon, 09 Feb 2026 09:56:10 +0000
Message-ID: <488675.patch.457a8d5fafc2@nixpkgs.nixlore.dev>
In-Reply-To: <488675@nixpkgs.nixlore.dev>
References: <488675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488675/commits/457a8d5fafc258512cd140b1760b5d2175bee5b7
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicode-emoji/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unicode-emoji/package.nix b/pkgs/by-name/un/unicode-emoji/package.nix
index 3ae7f80208f0..f78b6b088c1e 100644
--- a/pkgs/by-name/un/unicode-emoji/package.nix
+++ b/pkgs/by-name/un/unicode-emoji/package.nix
@@ -49,7 +49,8 @@ let
 in
 
 symlinkJoin {
-  name = "unicode-emoji-${version}";
+  inherit version;
+  pname = "unicode-emoji";
 
   paths = lib.attrValues srcs;
 

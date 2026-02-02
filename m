From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pan-bindings: set pname
Date: Mon, 02 Feb 2026 20:00:59 +0000
Message-ID: <486367.patch.8e57ad8ee94f@nixpkgs.nixlore.dev>
In-Reply-To: <486367@nixpkgs.nixlore.dev>
References: <486367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486367/commits/8e57ad8ee94f51078a9546b3d4612baaceb82f58
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pan-bindings/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pan-bindings/package.nix b/pkgs/by-name/pa/pan-bindings/package.nix
index b26acdd8a56e..d7501b2667ca 100644
--- a/pkgs/by-name/pa/pan-bindings/package.nix
+++ b/pkgs/by-name/pa/pan-bindings/package.nix
@@ -27,7 +27,7 @@ let
 in
 
 stdenv.mkDerivation {
-  name = "pan-bindings";
+  pname = "pan-bindings";
 
   inherit src version;
 

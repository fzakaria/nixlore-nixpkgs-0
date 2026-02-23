From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iortcw: set pname and version
Date: Mon, 23 Feb 2026 13:53:39 +0000
Message-ID: <493330.patch.2ca0360e0fa1@nixpkgs.nixlore.dev>
In-Reply-To: <493330@nixpkgs.nixlore.dev>
References: <493330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493330/commits/2ca0360e0fa1f1c15135eb266941b8bdc9ffc11b
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iortcw/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/io/iortcw/package.nix b/pkgs/by-name/io/iortcw/package.nix
index 49ceab43c5aa..4fdcec1e5e93 100644
--- a/pkgs/by-name/io/iortcw/package.nix
+++ b/pkgs/by-name/io/iortcw/package.nix
@@ -11,7 +11,8 @@ let
   });
 in
 buildEnv {
-  name = "iortcw";
+  inherit (sp) version;
+  pname = "iortcw";
 
   paths = [
     sp

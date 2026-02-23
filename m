From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape-with-extensions: set pname and version
Date: Mon, 23 Feb 2026 14:01:57 +0000
Message-ID: <493332.patch.5c5fc5bd3ef0@nixpkgs.nixlore.dev>
In-Reply-To: <493332@nixpkgs.nixlore.dev>
References: <493332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493332/commits/5c5fc5bd3ef046efa38579722d68140a75c36b24
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/inkscape/with-extensions.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/inkscape/with-extensions.nix b/pkgs/applications/graphics/inkscape/with-extensions.nix
index e7ba0b10e8ac..1b6b8444720c 100644
--- a/pkgs/applications/graphics/inkscape/with-extensions.nix
+++ b/pkgs/applications/graphics/inkscape/with-extensions.nix
@@ -15,7 +15,8 @@ let
 in
 
 symlinkJoin {
-  name = "inkscape-with-extensions-${lib.getVersion inkscape}";
+  inherit (inkscape) version;
+  pname = "inkscape-with-extensions";
 
   outputs = [
     "out"

From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gist: 6.0.0 -> 6.1.0
Date: Fri, 20 Nov 2026 09:19:06 +0000
Message-ID: <590777.patch.ec154179316b@nixpkgs.nixlore.dev>
In-Reply-To: <590777@nixpkgs.nixlore.dev>
References: <590777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590777/commits/ec154179316bf806ad3bffb553046d10834ff43e
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gist/package.nix b/pkgs/by-name/gi/gist/package.nix
index ba66e5c95e41..4ab8e8c112b0 100644
--- a/pkgs/by-name/gi/gist/package.nix
+++ b/pkgs/by-name/gi/gist/package.nix
@@ -8,8 +8,8 @@ buildRubyGem rec {
   inherit ruby;
   name = "${gemName}-${version}";
   gemName = "gist";
-  version = "6.0.0";
-  source.sha256 = "0qnd1jqd7b04871v4l73grcmi7c0pivm8nsfrqvwivm4n4b3c2hd";
+  version = "6.1.0";
+  source.sha256 = "sha256-R76lr4iZJrIN2VvHMnZdAjPZb69ZSj7Nvip4GO9jZdE=";
 
   meta = {
     description = "Upload code to https://gist.github.com (or github enterprise)";

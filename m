From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] nixos-vars: Delete some older code
Date: Wed, 29 Jul 2026 18:51:12 +0000
Message-ID: <547171.patch.daa86441895e@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/daa86441895e587bf24624253edb20cc0f440688
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/src/cli.py | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/src/cli.py b/pkgs/by-name/ni/nixos-vars/src/cli.py
index 796ecc6fe570..35488941d668 100644
--- a/pkgs/by-name/ni/nixos-vars/src/cli.py
+++ b/pkgs/by-name/ni/nixos-vars/src/cli.py
@@ -81,15 +81,3 @@ def main() -> None:
 	except VarsError as e:
 		print(str(e), file=sys.stderr)
 		exit(1)
-	# try:
-	# 	if args.command == "generate":
-	# 		handle_generate(args)
-	# 	elif args.command == "regenerate":
-	# 		handle_regenerate(args)
-	# 	elif args.command == "garbage-collect":
-	# 		handle_garbage_collect(args)
-	# 	elif args.command == "evaluate":
-	# 		handle_evaluate(args)
-	# except VarsError as e:
-	# 	print(str(e))
-	# 	exit(1)

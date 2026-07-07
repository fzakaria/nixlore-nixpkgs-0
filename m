From: "Reese" <r3es3y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos-rebuild-ng: run ruff format
Date: Tue, 07 Jul 2026 14:14:13 +0000
Message-ID: <539282.patch.172e2f3a36bb@nixpkgs.nixlore.dev>
In-Reply-To: <539282@nixpkgs.nixlore.dev>
References: <539282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539282/commits/172e2f3a36bbadc02cdabfa52c3637858e06a12f
X-GitHub-Login: R33S3Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 4bca0cc03678..230e51c56e44 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -249,7 +249,9 @@ def parse_args(
             parser.exit()
 
     if args.action is None:
-      parser.error(f"No valid subcommands. Type {parser.prog} --help for more information")
+        parser.error(
+            f"No valid subcommands. Type {parser.prog} --help for more information"
+        )
 
     def parser_warn(msg: str) -> None:
         print(f"{parser.prog}: warning: {msg}", file=sys.stderr)

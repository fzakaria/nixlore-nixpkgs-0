From: "Auto PR Bot" <auto-pr-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Improve code quality: auto-pr/docstrings-1780775376
Date: Sat, 06 Jun 2026 19:50:28 +0000
Message-ID: <528923.patch.b506e59fd240@nixpkgs.nixlore.dev>
In-Reply-To: <528923@nixpkgs.nixlore.dev>
References: <528923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528923/commits/b506e59fd2402a8d754df999f9a980d8448e1141
X-GitHub-Login: Lang-Qiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ninja/stub/ninja/__init__.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ninja/stub/ninja/__init__.py b/pkgs/development/python-modules/ninja/stub/ninja/__init__.py
index d6e7abe15205..54c420013e2b 100644
--- a/pkgs/development/python-modules/ninja/stub/ninja/__init__.py
+++ b/pkgs/development/python-modules/ninja/stub/ninja/__init__.py
@@ -10,4 +10,5 @@ def _program(name, args):
     return subprocess.call([os.path.join(BIN_DIR, name)] + args, close_fds=False)
 
 def ninja():
+    """Run the ninja build system with command-line arguments."""
     raise SystemExit(_program('ninja', sys.argv[1:]))

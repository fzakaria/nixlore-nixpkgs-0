From: "Ramses" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild-ng: reword docstring
Date: Mon, 06 Jul 2026 14:15:13 +0000
Message-ID: <538973.patch.8de14381defa@nixpkgs.nixlore.dev>
In-Reply-To: <538973@nixpkgs.nixlore.dev>
References: <538973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538973/commits/8de14381defab90bc1892551507585f0add4b0c4
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Thiago Kenji Okada <thiagokokada@gmail.com>
---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/process.py     | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 63b001a4af49..3ae6afa9c68c 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -32,14 +32,7 @@ SSH_DEFAULT_OPTS: Final = [
 
 
 def ssh_default_opts() -> list[str]:
-    """Default ssh options appended after NIX_SSHOPTS.
-
-    NIXOS_REBUILD_SSH_DEFAULT_OPTS replaces the built-in connection
-    sharing defaults, e.g. to reuse an externally managed ControlMaster
-    and the port forwards attached to it. Set it to the empty string to
-    fall back to the connection sharing configured in ssh_config, if
-    any.
-    """
+    "Default ssh options appended after NIX_SSHOPTS."
     env = os.getenv("NIXOS_REBUILD_SSH_DEFAULT_OPTS")
     if env is None:
         return SSH_DEFAULT_OPTS

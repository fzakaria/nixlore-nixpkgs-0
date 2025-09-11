From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] pkgs/os-specific: fix typos
Date: Thu, 11 Sep 2025 16:39:11 +0000
Message-ID: <442086.patch.92cb71d4095f@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/92cb71d4095f79cfcf43f715045c4cb47ca2d73b
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/update.py | 2 +-
 pkgs/os-specific/bsd/setup-hook.sh     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/update.py b/pkgs/os-specific/bsd/freebsd/update.py
index f6a7911e7e75..873dee6554d3 100755
--- a/pkgs/os-specific/bsd/freebsd/update.py
+++ b/pkgs/os-specific/bsd/freebsd/update.py
@@ -66,7 +66,7 @@ def query_version(work_dir: str) -> dict[str, typing.Any]:
     fields["major"] = parsed.major
     fields["minor"] = parsed.minor
 
-    # Extract the patch number from `RELAESE-p<patch>`, which is used
+    # Extract the patch number from `RELEASE-p<patch>`, which is used
     # e.g. in the "releng" branches.
     m = _RELEASE_PATCH_PATTERN.match(fields["branch"])
     if m is not None:
diff --git a/pkgs/os-specific/bsd/setup-hook.sh b/pkgs/os-specific/bsd/setup-hook.sh
index 08dfdd4b14b6..faf3f1974947 100644
--- a/pkgs/os-specific/bsd/setup-hook.sh
+++ b/pkgs/os-specific/bsd/setup-hook.sh
@@ -95,7 +95,7 @@ moveUsrDir() {
     if [ -d "$prefix/usr" ]; then
       # Didn't try using rsync yet because per
       # https://unix.stackexchange.com/questions/127712/merging-folders-with-mv,
-      # it's not neessarily better.
+      # it's not necessarily better.
       pushd "$prefix/usr"
       find . -type d -exec mkdir -p "$out/{}" \;
       find . \( -type f -o -type l \) -exec mv "{}" "$out/{}" \;

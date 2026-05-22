From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] runit: fix patch
Date: Fri, 22 May 2026 13:44:46 +0000
Message-ID: <523043.patch.f23fa1f2b9ea@nixpkgs.nixlore.dev>
In-Reply-To: <523043@nixpkgs.nixlore.dev>
References: <523043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523043/commits/f23fa1f2b9ea51949416def81209f9087be611ac
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/ru/runit/fix-ar-ranlib.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/runit/fix-ar-ranlib.patch b/pkgs/by-name/ru/runit/fix-ar-ranlib.patch
index c65a037d5242..02d070c06673 100644
--- a/pkgs/by-name/ru/runit/fix-ar-ranlib.patch
+++ b/pkgs/by-name/ru/runit/fix-ar-ranlib.patch
@@ -1,5 +1,5 @@
---- runit-2.1.2/src/print-ar.sh
-+++ runit-2.1.2/src/print-ar.sh
+--- a/src/print-ar.sh
++++ b/src/print-ar.sh
 @@ -1,7 +1,7 @@
  cat warn-auto.sh
  echo 'main="$1"; shift'

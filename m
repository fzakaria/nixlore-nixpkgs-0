From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] postgresql_15: 15.17 -> 15.18
Date: Fri, 15 May 2026 09:12:42 +0000
Message-ID: <520370.patch.26d2cc8f642c@nixpkgs.nixlore.dev>
In-Reply-To: <520370@nixpkgs.nixlore.dev>
References: <520370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520370/commits/26d2cc8f642cc3f9a4bc1f5ed98fc8edc546f312
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://www.postgresql.org/about/news/postgresql-184-1710-1614-1518-and-1423-released-3297/

(cherry picked from commit fd6286751aff5db40c1f12d77afee21f4b114e0a)
---
 pkgs/servers/sql/postgresql/15.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/15.nix b/pkgs/servers/sql/postgresql/15.nix
index ce7fa81ed7f2..633131478a21 100644
--- a/pkgs/servers/sql/postgresql/15.nix
+++ b/pkgs/servers/sql/postgresql/15.nix
@@ -1,7 +1,7 @@
 import ./generic.nix {
-  version = "15.17";
-  rev = "refs/tags/REL_15_17";
-  hash = "sha256-IxvCNJfTbbKT/2dFnNLk3fNUYDaRwHQeeAmvGc1w/OY=";
+  version = "15.18";
+  rev = "refs/tags/REL_15_18";
+  hash = "sha256-tw1zzgLXx7Jr4bi8rMKRmTJzOSQFGvrP2nHr9FcVrjs=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql15/dont-use-locale-a-on-musl.patch?id=f424e934e6d076c4ae065ce45e734aa283eecb9c";

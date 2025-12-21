From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tt-rss: Switch to new repo
Date: Sun, 21 Dec 2025 20:34:33 +0000
Message-ID: <473074.patch.a6006914632f@nixpkgs.nixlore.dev>
In-Reply-To: <473074@nixpkgs.nixlore.dev>
References: <473074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473074/commits/a6006914632f9764ef05eba279bcd499ca7d8ba7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e7b90daf169e9de4e010ace2236b0ad73bb5a457)
---
 pkgs/by-name/tt/tt-rss/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tt/tt-rss/package.nix b/pkgs/by-name/tt/tt-rss/package.nix
index e23cc622f76a..9d807e91d953 100644
--- a/pkgs/by-name/tt/tt-rss/package.nix
+++ b/pkgs/by-name/tt/tt-rss/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation rec {
   pname = "tt-rss";
-  version = "0-unstable-2025-04-17";
+  version = "0-unstable-2025-10-19";
 
   src = fetchgit {
-    url = "https://git.tt-rss.org/fox/tt-rss.git";
-    rev = "be82663ac9b59de8a135178a519efe9f7ebae213";
-    hash = "sha256-bZrmOOFB5HhiWsV6wWfqv3/wW4rf/05AX7qU+v1IBFE=";
+    url = "https://github.com/tt-rss/tt-rss.git";
+    rev = "f12f46bd6e9d186c0854c15ce4edde229143b848";
+    hash = "sha256-lpb7aum7EkpHFT0kcMwiH83qAjL2iSso+jKeKqk63so=";
   };
 
   installPhase = ''

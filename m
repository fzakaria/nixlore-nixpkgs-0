From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grayjay: 16 -> 17
Date: Tue, 24 Feb 2026 04:17:24 +0000
Message-ID: <493552.patch.abba3fbb9bc0@nixpkgs.nixlore.dev>
In-Reply-To: <493552@nixpkgs.nixlore.dev>
References: <493552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493552/commits/abba3fbb9bc0846882af3e5fd2fbb804657a3cda
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 56a9a2dc8563..1de247f231af 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -41,13 +41,13 @@
   _experimental-update-script-combinators,
 }:
 let
-  version = "16";
+  version = "17";
   src = fetchFromGitLab {
     domain = "gitlab.futo.org";
     owner = "videostreaming";
     repo = "Grayjay.Desktop";
     tag = version;
-    hash = "sha256-2PCa9nP98htK9p5N6QPPZT6aYqaoAEBmag9JGnoujso=";
+    hash = "sha256-/oeoLXKewjYkCO7naZNOzauWm1OYDKnsxXY9EkI7fTM=";
     fetchSubmodules = true;
     fetchLFS = true;
   };

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calceph: 4.0.5 -> 5.0.0
Date: Tue, 07 Jul 2026 00:52:00 +0000
Message-ID: <539114.patch.b1c2ad68261f@nixpkgs.nixlore.dev>
In-Reply-To: <539114@nixpkgs.nixlore.dev>
References: <539114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539114/commits/b1c2ad68261f28c631223ae8eeccbb25cdd3c323
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calceph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calceph/package.nix b/pkgs/by-name/ca/calceph/package.nix
index d72a3a3da734..9d36197cd626 100644
--- a/pkgs/by-name/ca/calceph/package.nix
+++ b/pkgs/by-name/ca/calceph/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "calceph";
-  version = "4.0.5";
+  version = "5.0.0";
   src = fetchFromGitLab {
     domain = "gitlab.obspm.fr";
     owner = "imcce_calceph";
     repo = "calceph";
     tag = "calceph_${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-V4Hh3FItBv3zYerNqNPeRJ5Afj3QTfdG3Ps5xeiDASg=";
+    hash = "sha256-bSgHRVPo0M8SIlw5uqZ0nyt5cVyg3WmxcHistV1FugY=";
   };
 
   nativeBuildInputs = [

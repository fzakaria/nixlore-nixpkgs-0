From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-engines.chewing: 2.1.4 -> 2.1.5
Date: Sat, 16 Aug 2025 02:39:46 +0000
Message-ID: <434126.patch.f7f8cf7fe496@nixpkgs.nixlore.dev>
In-Reply-To: <434126@nixpkgs.nixlore.dev>
References: <434126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434126/commits/f7f8cf7fe496baa09e501d5047dc62c9fc56973b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix
index 392406b32eec..49245c0ef7ae 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ibus-chewing";
-  version = "2.1.4";
+  version = "2.1.5";
 
   src = fetchFromGitHub {
     owner = "chewing";
     repo = "ibus-chewing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l2sXjXpiParDslVDG1mXmtGNj6qcLJMPxeaBYNQkqZA=";
+    hash = "sha256-jg7o5vrXKH+QxemJRvZ8IUJ4HRK9axYqnwUMmr4ebGY=";
   };
 
   nativeBuildInputs = [

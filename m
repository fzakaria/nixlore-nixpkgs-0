From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-engines.chewing: 2.1.5 -> 2.1.6
Date: Sun, 24 Aug 2025 17:46:48 +0000
Message-ID: <436529.patch.a02cec6cb6d5@nixpkgs.nixlore.dev>
In-Reply-To: <436529@nixpkgs.nixlore.dev>
References: <436529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436529/commits/a02cec6cb6d54038db50f003f934f86428d9b32b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix
index 49245c0ef7ae..0df8de3ba6b6 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-chewing/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ibus-chewing";
-  version = "2.1.5";
+  version = "2.1.6";
 
   src = fetchFromGitHub {
     owner = "chewing";
     repo = "ibus-chewing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jg7o5vrXKH+QxemJRvZ8IUJ4HRK9axYqnwUMmr4ebGY=";
+    hash = "sha256-griEIWdIcnHrTcHTfF/a8QFigmnAZ36YmUVMvTLZ1x4=";
   };
 
   nativeBuildInputs = [

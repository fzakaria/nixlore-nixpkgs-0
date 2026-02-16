From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-engines.m17n: 1.4.37 -> 1.4.40
Date: Mon, 16 Feb 2026 14:03:33 +0000
Message-ID: <491049.patch.41a579293d2f@nixpkgs.nixlore.dev>
In-Reply-To: <491049@nixpkgs.nixlore.dev>
References: <491049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491049/commits/41a579293d2fb1e989a0c2aa1edc0f9259c25ce1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix
index 9aa8fba3a442..01a8afa42e4e 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ibus-m17n";
-  version = "1.4.37";
+  version = "1.4.40";
 
   src = fetchFromGitHub {
     owner = "ibus";
     repo = "ibus-m17n";
     rev = version;
-    sha256 = "sha256-cJ5kRz1qu7lmCBjJBS8fBE5YdQMZiISWoK1a2KHZ4cQ=";
+    sha256 = "sha256-9ypwD/d6mHHbD3PjOH94Y+dlkccmQCo1wdmKyQ+Ed1c=";
   };
 
   nativeBuildInputs = [

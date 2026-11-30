From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluent-bit: 5.1.5 -> 5.2.1
Date: Mon, 30 Nov 2026 10:44:05 +0000
Message-ID: <595505.patch.f6ceebdfe82d@nixpkgs.nixlore.dev>
In-Reply-To: <595505@nixpkgs.nixlore.dev>
References: <595505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595505/commits/f6ceebdfe82ded7dbadc00f0c76728b76d5bf31b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluent-bit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
index db7db89822f3..c78cb7483127 100644
--- a/pkgs/by-name/fl/fluent-bit/package.nix
+++ b/pkgs/by-name/fl/fluent-bit/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fluent-bit";
-  version = "5.1.5";
+  version = "5.2.1";
 
   src = fetchFromGitHub {
     owner = "fluent";
     repo = "fluent-bit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L76MOMlT9xKGwtdnwtA1+lrLa50NnCqCvUdR12X1oao=";
+    hash = "sha256-Fw/diZZ7lC3y6T5BKWtZ9+gweim6j8MpAQ/peAMJOZE=";
   };
 
   # The source build documentation covers some dependencies and CMake options.

From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/open-interpreter: add happysalada to maintainers
Date: Fri, 04 Sep 2026 14:10:28 +0000
Message-ID: <559904.patch.1849df600659@nixpkgs.nixlore.dev>
In-Reply-To: <559904@nixpkgs.nixlore.dev>
References: <559904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559904/commits/1849df600659be2d9657c248582fc88f95cfebf8
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-interpreter/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/open-interpreter/package.nix b/pkgs/by-name/op/open-interpreter/package.nix
index 27144414650b..66e5b2430a0a 100644
--- a/pkgs/by-name/op/open-interpreter/package.nix
+++ b/pkgs/by-name/op/open-interpreter/package.nix
@@ -66,7 +66,10 @@ stdenv.mkDerivation rec {
     description = "The open-source terminal agent built for low-cost models";
     homepage = "https://github.com/openinterpreter/openinterpreter";
     license = licenses.asl20;
-    maintainers = with maintainers; [ _2hexed ];
+    maintainers = with maintainers; [
+      _2hexed
+      happysalada
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"

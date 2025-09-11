From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rofi-pass: replace `util-linux` with `util-linuxMinimal`
Date: Thu, 11 Sep 2025 06:23:01 +0000
Message-ID: <441977.patch.cb0bf42e7e09@nixpkgs.nixlore.dev>
In-Reply-To: <441977@nixpkgs.nixlore.dev>
References: <441977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441977/commits/cb0bf42e7e0960ba9623365c0f8e11af6809f201
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pass/rofi-pass.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/pass/rofi-pass.nix b/pkgs/tools/security/pass/rofi-pass.nix
index 7b323436e0a3..029dfb9cf37c 100644
--- a/pkgs/tools/security/pass/rofi-pass.nix
+++ b/pkgs/tools/security/pass/rofi-pass.nix
@@ -5,7 +5,7 @@
   makeBinaryWrapper,
   unstableGitUpdater,
   coreutils,
-  util-linux,
+  util-linuxMinimal,
   gnugrep,
   libnotify,
   pwgen,
@@ -67,7 +67,7 @@ stdenv.mkDerivation {
       libnotify
       pwgen
       rofi
-      util-linux
+      util-linuxMinimal
     ]
     ++ lib.optionals (backend == "x11") [
       (pass.withExtensions (ext: [ ext.pass-otp ]))

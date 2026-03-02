From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] perlPackages.IPCRun3: 0.048 -> 0.049
Date: Mon, 02 Mar 2026 09:00:44 +0000
Message-ID: <495754.patch.1aa27511c768@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/1aa27511c7687917d067540b4fd771d9e74e1bdd
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 9ef2f880a141..dd2d2105eef8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18255,10 +18255,10 @@ with self;
 
   IPCRun3 = buildPerlPackage {
     pname = "IPC-Run3";
-    version = "0.048";
+    version = "0.049";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/IPC-Run3-0.048.tar.gz";
-      hash = "sha256-PYHDzBtc/2nMqTYeLG443wNSJRrntB4v8/68hQ5GNWU=";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/IPC-Run3-0.049.tar.gz";
+      hash = "sha256-nQSK57muY4cbrpdroB4IHYhzktkE5dSLBOItNe0iARo=";
     };
     meta = {
       description = "Run a subprocess with input/output redirection";

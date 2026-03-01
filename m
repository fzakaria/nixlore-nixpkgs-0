From: "luojiyin" <luojiyin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] fix: typo comfirm -> confirm in command-not-found.pl
Date: Sun, 01 Mar 2026 13:35:22 +0000
Message-ID: <495519.patch.2c98aed40046@nixpkgs.nixlore.dev>
In-Reply-To: <495519@nixpkgs.nixlore.dev>
References: <495519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495519/commits/2c98aed40046fe3df6397e4ded2930b40aa993d4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 859fe63feedf460332a8e1e737d04046c047de18)
---
 .../modules/programs/command-not-found/command-not-found.pl | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
index 64f0f1a49877..199d971bda46 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.pl
+++ b/nixos/modules/programs/command-not-found/command-not-found.pl
@@ -49,10 +49,10 @@ if ($len == 0) {
         if ($ENV{"NIX_AUTO_RUN_INTERACTIVE"} // "") {
             while (1) {
                 print STDERR "'$program' from package '$package' will be run, confirm? [yn]: ";
-                chomp(my $comfirm = <STDIN>);
-                if (lc $comfirm eq "n") {
+                chomp(my $confirm = <STDIN>);
+                if (lc $confirm eq "n") {
                     exit 0;
-                } elsif (lc $comfirm eq "y") {
+                } elsif (lc $confirm eq "y") {
                     last;
                 }
             }

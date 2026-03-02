From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] perlPackages.IPCRun: 20231003.0 -> 20250809.0
Date: Mon, 02 Mar 2026 09:00:43 +0000
Message-ID: <495754.patch.88f02ec777bc@nixpkgs.nixlore.dev>
In-Reply-To: <495754@nixpkgs.nixlore.dev>
References: <495754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495754/commits/88f02ec777bc4e80f70f917135d2831dc65a7ee6
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 24b6d08e5390..9ef2f880a141 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18236,10 +18236,10 @@ with self;
 
   IPCRun = buildPerlPackage {
     pname = "IPC-Run";
-    version = "20231003.0";
+    version = "20250809.0";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TO/TODDR/IPC-Run-20231003.0.tar.gz";
-      hash = "sha256-6yW731kT0pF5fvG/6ZjxUTC0VdPtAqrN5oVvCyXk/lc=";
+      url = "mirror://cpan/authors/id/N/NJ/NJM/IPC-Run-20250809.0.tar.gz";
+      hash = "sha256-sehaMEBXhu2DeLaN1XFZMVrX3cClXkMqqe7KYWbKU/4=";
     };
     doCheck = false; # attempts a network connection to localhost
     propagatedBuildInputs = [ IOTty ];

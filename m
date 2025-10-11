From: "Martin Woods" <weti.sobe@pen-net.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tuxedo-drivers: added wetisobe to the maintainers
Date: Sat, 11 Oct 2025 10:59:55 +0000
Message-ID: <450968.patch.d41fe6300e93@nixpkgs.nixlore.dev>
In-Reply-To: <450968@nixpkgs.nixlore.dev>
References: <450968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450968/commits/d41fe6300e934d98848f9ec655746baf78d8b0e8
X-GitHub-Login: wetisobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 6 ++++++
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a07d0e41b379..dd14e7916dab 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27747,6 +27747,12 @@
     githubId = 43357387;
     keys = [ { fingerprint = "F844 80B2 0CA9 D6CC C7F5  2479 A776 D2AD 099E 8BC0"; } ];
   };
+  wetisobe = {
+    name = "Martin Woods";
+    github = "wetisobe";
+    email = "weti.sobe@pen-net.de";
+    githubId = 172606048;
+  };
   wetrustinprize = {
     email = "git@wetrustinprize.com";
     github = "wetrustinprize";
diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index ad86e6220e40..db9efc0dc13a 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
       keksgesicht
       xaverdh
       XBagon
+      wetisobe
     ];
     platforms = lib.platforms.linux;
   };

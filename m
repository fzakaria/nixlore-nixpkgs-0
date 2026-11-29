From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencloud: 9.1.0 -> 9.2.0, opencloud-web: 8.2.2 -> 8.3.0
Date: Sun, 29 Nov 2026 12:05:44 +0000
Message-ID: <595004.patch.63745561b08f@nixpkgs.nixlore.dev>
In-Reply-To: <595004@nixpkgs.nixlore.dev>
References: <595004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595004/commits/63745561b08fd30a500c49973be7eadeeb8e164b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencloud/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index 717078c78a77..c30a531c52b7 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -1,10 +1,10 @@
 import ./generic.nix {
-  version = "9.1.0";
+  version = "9.2.0";
   production = false;
-  hash = "sha256-AZr4JB6PmCx1jqYzzETU/QgTMlDcmu31KQEhDzZbW8s=";
-  webVersion = "8.2.2";
-  webHash = "sha256-HyuHWi4G39MN6rQpqbduCbcmKqOQhMHpxKzwn2XpEM8=";
-  webPnpmDepsHash = "sha256-n6zv/QpZw81qDrFP/QmU3VTf+zbX0Vn2SpemB1MvfNA=";
+  hash = "sha256-teSXFj5GVVEE657iP0uQEe/aUXtwoaCNRsLWd9KhcTI=";
+  webVersion = "8.3.0";
+  webHash = "sha256-YXxpzoOxaCjqpthcwrji2jlgzQJ4lDd7IZQS36nN6Po=";
+  webPnpmDepsHash = "sha256-BAZaU5yLFID96oMm4h92nox/FDP/d/tqdoSNT3DBOj8=";
   idpWebPnpmDepsHash = "sha256-k6CzXQuUMXWiUnviljRx1u1ApmORRZhdlUQBlgMh02I=";
   nixUpdateExtraArgs = [
     "--override-filename"

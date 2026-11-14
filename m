From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencloud: 8.1.0 -> 9.1.0, opencloud.web: 8.1.0 -> 8.2.2
Date: Sat, 14 Nov 2026 12:44:38 +0000
Message-ID: <588150.patch.8b05ee87d594@nixpkgs.nixlore.dev>
In-Reply-To: <588150@nixpkgs.nixlore.dev>
References: <588150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588150/commits/8b05ee87d59464f99ae4b982735610009ee15885
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencloud/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/opencloud/package.nix b/pkgs/by-name/op/opencloud/package.nix
index d72f9f52a3fb..717078c78a77 100644
--- a/pkgs/by-name/op/opencloud/package.nix
+++ b/pkgs/by-name/op/opencloud/package.nix
@@ -1,11 +1,11 @@
 import ./generic.nix {
-  version = "8.1.0";
+  version = "9.1.0";
   production = false;
-  hash = "sha256-Y7S26FWP+QkOdbuwu32xOgpAoupIoOnCu3KtzNjKev0=";
-  webVersion = "8.1.0";
-  webHash = "sha256-AiRxobjUk38IqCoSzoijMbLPzQGdSFeRCTIkKGfcR90=";
-  webPnpmDepsHash = "sha256-z+uy+Ys0wflLNtUqbfETfkztOmkN72cAptBPOytdMXg=";
-  idpWebPnpmDepsHash = "sha256-rj6KFrzuINVpxrrel2p2iWtJVH8Zg1jrZEIAs8S+8Qs=";
+  hash = "sha256-AZr4JB6PmCx1jqYzzETU/QgTMlDcmu31KQEhDzZbW8s=";
+  webVersion = "8.2.2";
+  webHash = "sha256-HyuHWi4G39MN6rQpqbduCbcmKqOQhMHpxKzwn2XpEM8=";
+  webPnpmDepsHash = "sha256-n6zv/QpZw81qDrFP/QmU3VTf+zbX0Vn2SpemB1MvfNA=";
+  idpWebPnpmDepsHash = "sha256-k6CzXQuUMXWiUnviljRx1u1ApmORRZhdlUQBlgMh02I=";
   nixUpdateExtraArgs = [
     "--override-filename"
     "pkgs/by-name/op/opencloud/package.nix"

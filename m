From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2026-04-18 -> 0.4.0-unstable-2026-04-30
Date: Sat, 02 May 2026 08:13:33 +0000
Message-ID: <515779.patch.493f54e64125@nixpkgs.nixlore.dev>
In-Reply-To: <515779@nixpkgs.nixlore.dev>
References: <515779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515779/commits/493f54e6412523d856780bb75bcb1c09ff2e1844
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index f1fb9e9cd6ae..21c85f1f5f76 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "chirp";
-  version = "0.4.0-unstable-2026-04-18";
+  version = "0.4.0-unstable-2026-04-30";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "e7347e6a66ef8f9edb50e3e534510c2d3ae6b329";
-    hash = "sha256-TK+lwoEoETcpVe0Xfevg3GUKPQlSKXof+gfmAs6R27Q=";
+    rev = "68546632f7dd949a8861c3cc3358de9747a70ef2";
+    hash = "sha256-TOV1jks2HFw0OqKgtD67WLtimBRtxMWNG3hSnYszldA=";
   };
 
   nativeBuildInputs = [

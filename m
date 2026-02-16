From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nph: 0.6.2 -> 0.7.0
Date: Mon, 16 Feb 2026 19:39:04 +0000
Message-ID: <491126.patch.37a76eca4099@nixpkgs.nixlore.dev>
In-Reply-To: <491126@nixpkgs.nixlore.dev>
References: <491126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491126/commits/37a76eca40994489e2f2bc27358f6654eb544973
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/nph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/np/nph/package.nix b/pkgs/by-name/np/nph/package.nix
index e0b45242c968..f188730fd232 100644
--- a/pkgs/by-name/np/nph/package.nix
+++ b/pkgs/by-name/np/nph/package.nix
@@ -6,7 +6,7 @@
 
 buildNimPackage (finalAttrs: {
   pname = "nph";
-  version = "0.6.2";
+  version = "0.7.0";
 
   postPatch = ''
     substituteInPlace src/nph.nim \
@@ -17,7 +17,7 @@ buildNimPackage (finalAttrs: {
     owner = "arnetheduck";
     repo = "nph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rO6nEdW36CoQF30VP+zR+Osw2AuBmkXC+ugPrhDvH4o=";
+    hash = "sha256-mH7yEyveR6cM7CFr93rO2K/5tAtKbawyTgbtU0kk5o8=";
   };
 
   lockFile = ./lock.json;

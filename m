From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timbl: 6.10 -> 6.11
Date: Sat, 13 Dec 2025 02:34:10 +0000
Message-ID: <470329.patch.17295cc63728@nixpkgs.nixlore.dev>
In-Reply-To: <470329@nixpkgs.nixlore.dev>
References: <470329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470329/commits/17295cc637285351f64fa58141d63b36d65fabd0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timbl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/timbl/package.nix b/pkgs/by-name/ti/timbl/package.nix
index e3147266c307..c61967494d49 100644
--- a/pkgs/by-name/ti/timbl/package.nix
+++ b/pkgs/by-name/ti/timbl/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "timbl";
-  version = "6.10";
+  version = "6.11";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "timbl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kAPYKAlgr9c4OU6ARTizOmWvQa1mrK0IoOWshJ4Ctjg=";
+    hash = "sha256-DzHVUb+inFQ4Z0zrAUuO1+4775ZLMp/gDyN8x7z8EKI=";
   };
 
   nativeBuildInputs = [

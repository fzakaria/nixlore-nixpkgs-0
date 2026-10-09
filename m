From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquidsoap: 2.4.5 -> 2.4.6
Date: Fri, 09 Oct 2026 19:25:17 +0000
Message-ID: <572223.patch.44bb62dd77d2@nixpkgs.nixlore.dev>
In-Reply-To: <572223@nixpkgs.nixlore.dev>
References: <572223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572223/commits/44bb62dd77d2f1e7da6c977ec0a21720dec60370
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liquidsoap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liquidsoap/package.nix b/pkgs/by-name/li/liquidsoap/package.nix
index c0eefe665671..bc44ac4d3f29 100644
--- a/pkgs/by-name/li/liquidsoap/package.nix
+++ b/pkgs/by-name/li/liquidsoap/package.nix
@@ -26,13 +26,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "liquidsoap";
-  version = "2.4.5";
+  version = "2.4.6";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "liquidsoap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9H0+si3JRw+NIBMWREHm4zzm4D4Asjoi6JbsJqJEpN0=";
+    hash = "sha256-N9aZ6IaasUyCf2wtU2eCMUoB7AJADbMgJ/M8oz2hOT4=";
   };
 
   postPatch = ''

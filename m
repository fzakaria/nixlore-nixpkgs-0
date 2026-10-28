From: "Chemaclass" <chemaclass@outlook.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] phel: 0.51.0 -> 0.54.0
Date: Wed, 28 Oct 2026 21:02:59 +0000
Message-ID: <580230.patch.2e0399aac330@nixpkgs.nixlore.dev>
In-Reply-To: <580230@nixpkgs.nixlore.dev>
References: <580230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580230/commits/2e0399aac33021a4a96d801832840ac8052af586
X-GitHub-Login: Chemaclass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phel/package.nix b/pkgs/by-name/ph/phel/package.nix
index a6f3e3be8d9e..b6c1fe54d3c8 100644
--- a/pkgs/by-name/ph/phel/package.nix
+++ b/pkgs/by-name/ph/phel/package.nix
@@ -7,16 +7,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "phel";
-  version = "0.51.0";
+  version = "0.54.0";
 
   src = fetchFromGitHub {
     owner = "phel-lang";
     repo = "phel-lang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z3pTEIi37FzMzPPDNDIWz49/SMKkFWHUOOIib3ZQWG4=";
+    hash = "sha256-TJaQWdCTmpM5DAQf2qdHyDzZvNdctNRoeVT74lBoZPk=";
   };
 
-  vendorHash = "sha256-4Pwzv/6njVwKeCK8WPZSDxWRxMsir3t/d/pbrY4qyFg=";
+  vendorHash = "sha256-s4GM2M1s7zV78XLWoipSQzm1eNzW+TQhhMVFCKfCLlc=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
